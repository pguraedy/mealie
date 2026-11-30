# Mealie, rebuilt to run on pre-x86-64-v2 CPUs (e.g. AMD K10 / Llano, Core 2).
# Upstream NumPy wheels require SSE4.1/SSE4.2 (X86_V2); this recompiles NumPy
# from source with no CPU baseline. Runtime dispatch still uses newer
# instructions when the host CPU has them.
ARG MEALIE_TAG=latest
FROM ghcr.io/mealie-recipes/mealie:${MEALIE_TAG}

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends build-essential pkg-config; \
    NPV="$(/opt/mealie/bin/pip show numpy | awk '/^Version:/{print $2}')"; \
    /opt/mealie/bin/pip install --no-cache-dir --force-reinstall --no-deps \
        --no-binary numpy \
        -Csetup-args=-Dcpu-baseline=none \
        -Csetup-args=-Dcpu-baseline-detect=disabled \
        "numpy==${NPV}"; \
    apt-get purge -y --auto-remove build-essential pkg-config; \
    rm -rf /var/lib/apt/lists/* /root/.cache
