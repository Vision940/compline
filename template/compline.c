/* compline - based on example template.c for loadable builtin */

/* See Makefile for compilation details. */

#include <config.h>

#if defined (HAVE_UNISTD_H)
#  include <unistd.h>
#endif
#include "bashansi.h"
#include <stdio.h>
#include <errno.h>

#include "loadables.h"
#include "readline.h"
#include "builtext.h"

#if !defined (errno)
extern int errno;
#endif

extern char *strerror (int);

int
compline_builtin (WORD_LIST *list)
{
  int opt, rval;

  rval = EXECUTION_SUCCESS;
  reset_internal_getopt ();
  while ((opt = internal_getopt (list, "")) != -1)
    {
      switch (opt)
	{
	CASE_HELPOPT;
	default:
	  builtin_usage ();
	  return (EX_USAGE);
	}
    }
  list = loptend;

  return (rval);
}

/* Called when `compline' is enabled and loaded from the shared object.  If this
   function returns 0, the load fails. */
int
compline_builtin_load (char *name)
{
  return (1);
}

/* Called when `compline' is disabled. */
void
compline_builtin_unload (char *name)
{
}

char *compline_doc[] = {
	"Command line completion plugin.",
	"",
	"compline enable",
	"compline disable",
	(char *)NULL
};

struct builtin compline_struct = {
	"compline",			/* builtin name */
	compline_builtin,		/* function implementing the builtin */
	BUILTIN_ENABLED,		/* initial flags for builtin */
	compline_doc,			/* array of long documentation strings. */
	"compline enable|disable",			/* usage synopsis; becomes short_doc */
	0				/* reserved for internal use */
};
