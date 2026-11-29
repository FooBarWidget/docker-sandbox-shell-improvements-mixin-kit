FROM scratch

COPY bin/* /usr/local/bin/
COPY resources/ /usr/local/share/shell-improvements/

ENV EDITOR=nano
ENV PAGER=less-r

# Fixes bash UTF-8 prompt line wrapping issues due to missing locale settings
ENV LANG=C.UTF-8
ENV LC_CTYPE=C.UTF-8
