#!/usr/bin/env sh
##############################################################################
## Gradle start up script for UN*X
##############################################################################
# Set default JVM options if not set
: ${JAVA_OPTS:=}
: ${GRADLE_OPTS:=}
CLASSPATH=$APP_HOME/gradle/wrapper/gradle-wrapper.jar
# Determine the Java command to use to start the JVM.
if [ -n "$JAVA_HOME" ] ; then
    if [ -x "$JAVA_HOME/jre/sh/java" ] ; then
        # IBM's JDK on AIX uses strange locations for the executables
        JAVACMD="$JAVA_HOME/jre/sh/java"
    else
        JAVACMD="$JAVA_HOME/bin/java"
    fi
    if [ ! -x "$JAVACMD" ] ; then
        die "ERROR: JAVA_HOME is set to an invalid directory: $JAVA_HOME
Please set the JAVA_HOME variable in your environment to match the
location of your Java installation."
    fi
else
    JAVACMD="java"
    which java >/dev/null 2>&1 || die "ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH.
Please set the JAVA_HOME variable in your environment to match the
location of your Java installation."
fi
APP_NAME="Gradle"
APP_BASE_NAME=`basename "$0"`
# Resolve APP_HOME
PRG="$0"
# need this for relative symlinks.
while [ -h "$PRG" ] ; do
  ls=`ls -ld "$PRG"`
  link=`expr "$ls" : '.*-> \(.*\)$'`
  if expr "$link" : '/.*' > /dev/null; then
    PRG="$link"
  else
    PRG=`dirname "$PRG"`"/$link"
  fi
done
SAVED="`pwd`"
APP_HOME=`dirname "$PRG"`
APP_HOME=`cd "$APP_HOME" && pwd`
cd "$SAVED"
exec "$JAVACMD" $JAVA_OPTS $GRADLE_OPTS       -Dorg.gradle.appname="$APP_BASE_NAME"       -classpath "$CLASSPATH"       org.gradle.wrapper.GradleWrapperMain "$@"
