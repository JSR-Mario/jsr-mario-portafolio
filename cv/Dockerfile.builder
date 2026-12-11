FROM alpine:latest
RUN apk update && apk add --no-cache \
    texlive \
    texlive-latexextra \
    texlive-xetex \
    poppler-utils \
    fontconfig \
    freetype \
    curl \
    unzip && \
    TEXMFDIST="$(kpsewhich -var-value=TEXMFDIST)" && \
    curl -sL https://mirrors.ctan.org/fonts/fontawesome5.zip -o /tmp/fa5.zip && \
    unzip -q /tmp/fa5.zip -d /tmp && \
    mkdir -p "${TEXMFDIST}/tex/latex/fontawesome5" \
             "${TEXMFDIST}/fonts/enc/dvips/fontawesome5" \
             "${TEXMFDIST}/fonts/map/dvips/fontawesome5" \
             "${TEXMFDIST}/fonts/opentype/public/fontawesome5" \
             "${TEXMFDIST}/fonts/tfm/public/fontawesome5" \
             "${TEXMFDIST}/fonts/type1/public/fontawesome5" && \
    cp -r /tmp/fontawesome5/tex/* "${TEXMFDIST}/tex/latex/fontawesome5/" && \
    cp -r /tmp/fontawesome5/enc/* "${TEXMFDIST}/fonts/enc/dvips/fontawesome5/" && \
    cp -r /tmp/fontawesome5/map/* "${TEXMFDIST}/fonts/map/dvips/fontawesome5/" && \
    cp -r /tmp/fontawesome5/opentype/* "${TEXMFDIST}/fonts/opentype/public/fontawesome5/" && \
    cp -r /tmp/fontawesome5/tfm/* "${TEXMFDIST}/fonts/tfm/public/fontawesome5/" && \
    cp -r /tmp/fontawesome5/type1/* "${TEXMFDIST}/fonts/type1/public/fontawesome5/" && \
    rm -rf /tmp/fa5.zip /tmp/fontawesome5 && \
    mktexlsr && \
    updmap-sys --enable Map=fontawesome5.map
WORKDIR /work
