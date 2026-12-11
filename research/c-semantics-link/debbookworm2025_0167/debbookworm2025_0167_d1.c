/* curl lib/netrc.c (D1、input/D1/lib/netrc.c、sha256 28f2ad8b8518dd61527f3463c47bd32fd07dd9d74bce70b03fae7b3e1d2f8bd7)
 * enum と #define、関数の本体は extract.py が原文から切り出したもの。手で編集しない。 */
#include "prelude_d.h"

enum host_lookup_state {
  NOTHING,
  HOSTFOUND,    /* the 'machine' keyword was found */
  HOSTVALID,    /* this is "our" machine! */
  MACDEF
};

enum found_state {
  NONE,
  LOGIN,
  PASSWORD
};

#define FOUND_LOGIN    1
#define FOUND_PASSWORD 2

#define NETRC_FILE_MISSING 1
#define NETRC_FAILED -1
#define NETRC_SUCCESS 0

/*
 * Returns zero on success.
 */

static int parsenetrc(const char *host,
                      char **loginp, /* might point to a username */
                      char **passwordp,
                      char *netrcfile)
{
  FILE *file;
  int retcode = NETRC_FILE_MISSING;
  char *login = *loginp;
  char *password = NULL;
  bool specific_login = login; /* points to something */
  enum host_lookup_state state = NOTHING;
  enum found_state keyword = NONE;
  unsigned char found = 0; /* login + password found bits, as they can come in
                              any order */
  bool our_login = FALSE;  /* found our login name */

  DEBUGASSERT(netrcfile);
  DEBUGASSERT(!*passwordp);

  file = fopen(netrcfile, FOPEN_READTEXT);
  if(file) {
    bool done = FALSE;
    char netrcbuffer[4096];
    int  netrcbuffsize = (int)sizeof(netrcbuffer);

    while(!done && Curl_get_line(netrcbuffer, netrcbuffsize, file)) {
      char *tok;
      char *tok_end;
      bool quoted;
      if(state == MACDEF) {
        if((netrcbuffer[0] == '\n') || (netrcbuffer[0] == '\r'))
          state = NOTHING;
        else
          continue;
      }
      tok = netrcbuffer;
      while(tok && !done) {
        while(ISBLANK(*tok))
          tok++;
        /* tok is first non-space letter */
        if(!*tok || (*tok == '#'))
          /* end of line or the rest is a comment */
          break;

        /* leading double-quote means quoted string */
        quoted = (*tok == '\"');

        tok_end = tok;
        if(!quoted) {
          while(!ISSPACE(*tok_end))
            tok_end++;
          *tok_end = 0;
        }
        else {
          bool escape = FALSE;
          bool endquote = FALSE;
          char *store = tok;
          tok_end++; /* pass the leading quote */
          while(*tok_end) {
            char s = *tok_end;
            if(escape) {
              escape = FALSE;
              switch(s) {
              case 'n':
                s = '\n';
                break;
              case 'r':
                s = '\r';
                break;
              case 't':
                s = '\t';
                break;
              }
            }
            else if(s == '\\') {
              escape = TRUE;
              tok_end++;
              continue;
            }
            else if(s == '\"') {
              tok_end++; /* pass the ending quote */
              endquote = TRUE;
              break;
            }
            *store++ = s;
            tok_end++;
          }
          *store = 0;
          if(escape || !endquote) {
            /* bad syntax, get out */
            retcode = NETRC_FAILED;
            goto out;
          }
        }

        switch(state) {
        case NOTHING:
          if(strcasecompare("macdef", tok)) {
            /* Define a macro. A macro is defined with the specified name; its
               contents begin with the next .netrc line and continue until a
               null line (consecutive new-line characters) is encountered. */
            state = MACDEF;
          }
          else if(strcasecompare("machine", tok)) {
            /* the next tok is the machine name, this is in itself the
               delimiter that starts the stuff entered for this machine,
               after this we need to search for 'login' and
               'password'. */
            state = HOSTFOUND;
            keyword = NONE;
            found = 0;
            our_login = FALSE;
            Curl_safefree(password);
            if(!specific_login)
              Curl_safefree(login);
          }
          else if(strcasecompare("default", tok)) {
            state = HOSTVALID;
            retcode = NETRC_SUCCESS; /* we did find our host */
          }
          break;
        case MACDEF:
          if(!strlen(tok)) {
            state = NOTHING;
          }
          break;
        case HOSTFOUND:
          if(strcasecompare(host, tok)) {
            /* and yes, this is our host! */
            state = HOSTVALID;
            retcode = NETRC_SUCCESS; /* we did find our host */
          }
          else
            /* not our host */
            state = NOTHING;
          break;
        case HOSTVALID:
          /* we are now parsing sub-keywords concerning "our" host */
          if(keyword == LOGIN) {
            if(specific_login) {
              our_login = !Curl_timestrcmp(login, tok);
            }
            else {
              our_login = TRUE;
              free(login);
              login = strdup(tok);
              if(!login) {
                retcode = NETRC_FAILED; /* allocation failed */
                goto out;
              }
            }
            found |= FOUND_LOGIN;
            keyword = NONE;
          }
          else if(keyword == PASSWORD) {
            free(password);
            password = strdup(tok);
            if(!password) {
              retcode = NETRC_FAILED; /* allocation failed */
              goto out;
            }
            found |= FOUND_PASSWORD;
            keyword = NONE;
          }
          else if(strcasecompare("login", tok))
            keyword = LOGIN;
          else if(strcasecompare("password", tok))
            keyword = PASSWORD;
          else if(strcasecompare("machine", tok)) {
            /* a new machine here */
            state = HOSTFOUND;
            keyword = NONE;
            found = 0;
            Curl_safefree(password);
            if(!specific_login)
              Curl_safefree(login);
          }
          else if(strcasecompare("default", tok)) {
            state = HOSTVALID;
            retcode = NETRC_SUCCESS; /* we did find our host */
            Curl_safefree(password);
            if(!specific_login)
              Curl_safefree(login);
          }
          if((found == (FOUND_PASSWORD|FOUND_LOGIN)) && our_login) {
            done = TRUE;
            break;
          }
          break;
        } /* switch (state) */
        tok = ++tok_end;
      }
    } /* while Curl_get_line() */

    out:
    if(!retcode) {
      if(!password && our_login) {
        /* success without a password, set a blank one */
        password = strdup("");
        if(!password)
          retcode = 1; /* out of memory */
      }
      else if(!login && !password)
        /* a default with no credentials */
        retcode = NETRC_FILE_MISSING;
    }
    if(!retcode) {
      /* success */
      if(!specific_login)
        *loginp = login;
      *passwordp = password;
    }
    else {
      if(!specific_login)
        free(login);
      free(password);
    }
    fclose(file);
  }

  return retcode;
}
#include "epilogue.h"
