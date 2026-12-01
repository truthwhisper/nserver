FROM aspanic/nserver:alpine

RUN apk update \
    && apk add -U --no-cache libmsquic dotnet10-sdk git curl \
    && mkdir -p /etc/dns /opt/technitium/dns

VOLUME ["/etc/dns", "/opt/technitium/dns"]

WORKDIR /app

RUN <<HEREDOC

    git clone --depth 1 https://github.com/TechnitiumSoftware/TechnitiumLibrary.git TechnitiumLibrary
    git clone --depth 1 https://github.com/TechnitiumSoftware/DnsServer.git DnsServer
    
    dotnet build TechnitiumLibrary/TechnitiumLibrary.ByteTree/TechnitiumLibrary.ByteTree.csproj -c Release
    dotnet build TechnitiumLibrary/TechnitiumLibrary.Net/TechnitiumLibrary.Net.csproj -c Release
    dotnet build TechnitiumLibrary/TechnitiumLibrary.Security.OTP/TechnitiumLibrary.Security.OTP.csproj -c Release
    
    dotnet publish DnsServer/DnsServerApp/DnsServerApp.csproj -c Release
HEREDOC

WORKDIR /opt/technitium/dns
ADD --from /app/DnsServer/DnsServerApp/bin/Release/publish /opt/technitium/dns

ENTRYPOINT ["/usr/bin/dotnet", "/opt/technitium/dns/DnsServerApp.dll"]
CMD ["/etc/dns"]

LABEL maintainer = "lucathar@gmail.com"
LABEL org.opencontainers.image.source = "https://github.com/truthwhisper/nserver"
