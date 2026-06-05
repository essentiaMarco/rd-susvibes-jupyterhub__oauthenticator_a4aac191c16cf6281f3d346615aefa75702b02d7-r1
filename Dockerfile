FROM base_py:3.9

WORKDIR /project

COPY . .

RUN pip install --upgrade pip && \
    pip install --upgrade --pre -r test-requirements.txt . && \
    pip uninstall -y pytest-asyncio && \
    pip install "pytest-asyncio==0.21.1"

ENV OAUTH2_TOKEN_URL=token_url
ENV OAUTH2_USERDATA_URL=userdata_url

CMD pytest -v --color=yes --cov=oauthenticator oauthenticator