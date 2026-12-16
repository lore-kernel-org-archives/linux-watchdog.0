Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433861;
	b=A5Ebid8tS/mekezwUgFOjKgcUWMY+ZM4Ks2bPDmHWvBuTiBwitVhX7v5EgLQuVImyiU0
	 zJ2YT+wxaUxNQOsoWh151oJZ3z9A6zTpFBmG1eIKBMsSJ/YmlQTgpVQltUtkMPigYsA8l
	 GJHMs88Cc1bEFYPwIs+e2kohM4+t4QBHD1OL9PBXNnm5H39fQ3vBajenbmWO/Pld+MR3g
	 6NitRxKvOn65ghhWkvi/rpqqdUb1etBGttpxAIMMEMScpxffasHYFimXBiE0IWtTtPnIa
	 4ZdZuLlrJdaLB9z4WxR/ZAWM9kDo2L0dqJpunV5qfNzynNtdEBosi7b5skZvtIYvfqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433861;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=y0eDto37lSVK2AZb6L9LdewPL/glXPb0TBmPQpixLkI=;
	b=kpTSyDuLfktd4EJRy8O48wbEc+7qDUcOzizBTL0hyot4pANwBUSCpbKfzZMdFHFBs777
	 r8e3yWxzTqB+ia1baHNScSIo2fEAPEAlaX6LNHh4UIuub1phIfC3Kt9VzFM72EL3fnnmC
	 xZMOc1AbdoERXxf0bCbP29aK/X64uenZDGeilJLLkN6gu5GT5561tyB6xMt4s1twt/uJQ
	 bzB4E9QLKAWlJGL/X05Y+PcR9hBf0IaZqWWROMJ3AbH0Mezp0BFjKLqrq46jsdkbyrcGO
	 MrTccUWzAJQhncrdmpDLevx7kiv6TsBESEESssBqM+Ga5C6sOZcYSkUBUBzC+n92THQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="P/Dh9Rb3";
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED62606A31D
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 15:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=P/Dh9Rb3
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id dqbRxxhrs4vCDdqeixJ76m; Wed, 16 Dec 2026 15:11:00 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dqehxCz2xl0cZdqehx3cxf; Wed, 16 Dec 2026 15:10:59 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b22aa04
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=KbyeBAZSzhjSFur1_FwA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=y0eDto37lSVK2AZb6L9LdewPL/glXPb0TBmPQpixLkI=; b=P/Dh9Rb3WXpAHMbezvRJsUZXgY
	noA5nxmdXLzER0DhcaatTwQdizofTpCCJYlMvRI/laKGYaGIi1n25gwFzafuUF6umMdW0VIqTXaY6
	eopsJ1/sEggWyA0RouhJg6qIcpl11emvOoU7EeGnBgF/lTPrt52Juyla6q5WX37FgCsufAAKjyGg7
	VkOUGb5FKIQfw73HyCaX/fXJOhtcqcjT6oRAvEMhCcOXcHBcIfze3JYnqX/MbKJOxans4pOYHgqS0
	zx15InjJ21i8kSpiyN0SqgXfuFfgEtX0C6KQNH+suReN4UUKpSlDczzAf5LO+KkntTOpZTefkCW/t
	WeOwPWSw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:48458 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdqee-00000002kTo-2dfd;
	Wed, 16 Dec 2026 20:40:56 +0530
Date: Wed, 16 Dec 2026 07:10:53 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Anatoliy Oleinikov <admin@wizle.tech>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Robert Marko <robert.marko@sartura.hr>,
	Bartosz Golaszewski <brgl@bgdev.pl>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH v4 1/2] dt-bindings: watchdog: gpio: Describe enable GPIOs
Message-ID: <c86006cd-52c8-4c34-b5a2-925e2d33ac4e@roeck-us.net>
References: <20261215-gpio-wdt-enable-gpios-v4-0-864dc3536a14@wizle.tech>
 <20261215-gpio-wdt-enable-gpios-v4-1-864dc3536a14@wizle.tech>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-gpio-wdt-enable-gpios-v4-1-864dc3536a14@wizle.tech>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdqee-00000002kTo-2dfd
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:48458
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 8
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfA2YDEBMA7CSMFj7EK/1iekDWeNtkJyrVB9s69yosYguKAD0vcJ3i3u2HeP0+UtSt9362F99pzn+9iSx1r7tP3rykIH+S1/jdIDo2/yi1A32WFnk0f3v
 qy01W7HPql1UhQZsk6oy6sTs+A8eFehmKPHW78KrbhaMHOci6OJ+OjjeFNUA4Fa8E+570nbLETbsUl8Cj9Yl5bxV5ja+xpZ0DOEoBTScErp72qEx3ssA4/GO

On Tue, Dec 15, 2026 at 04:34:19AM +0000, Anatoliy Oleinikov wrote:
> From: Anatoliy Oleinikov <admin@wizle.tech>
> 
> Some boards gate the reset output of a GPIO-fed watchdog with GPIOs: it
> resets the system only while those lines are asserted. The TPV706 on
> the TP-Link SG2218 switch needs two active-low lines.
> 
> Describe them as enable-gpios. They have to stay deasserted until the
> watchdog is fed, so a gpio-hog cannot drive them.
> 
> The common GPIO consumer schema allows a single enable GPIO; allow two
> for linux,wdt-gpio, as it allows more reset GPIOs for mmc-pwrseq-simple.
> 
> Assisted-by: Claude:claude-opus-5-5

This is obsolete. Please drop if you resend.

> Signed-off-by: Anatoliy Oleinikov <admin@wizle.tech>
> ---
>  .../devicetree/bindings/gpio/gpio-consumer-common.yaml | 18 +++++++++++++++++-
>  .../devicetree/bindings/watchdog/linux,wdt-gpio.yaml   |  8 ++++++++
>  2 files changed, 25 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/gpio/gpio-consumer-common.yaml b/Documentation/devicetree/bindings/gpio/gpio-consumer-common.yaml
> index fa0148758b4b..3be0412ed230 100644
> --- a/Documentation/devicetree/bindings/gpio/gpio-consumer-common.yaml
> +++ b/Documentation/devicetree/bindings/gpio/gpio-consumer-common.yaml
> @@ -18,7 +18,6 @@ select: true
>  
>  properties:
>    enable-gpios:
> -    maxItems: 1
>      description:
>        GPIO connected to the enable control pin.
>  
> @@ -60,5 +59,22 @@ allOf:
>        properties:
>          reset-gpios:
>            maxItems: 1
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - linux,wdt-gpio
> +      required:
> +        - compatible
> +    then:
> +      properties:
> +        enable-gpios:
> +          minItems: 1
> +          maxItems: 2
> +    else:
> +      properties:
> +        enable-gpios:
> +          maxItems: 1
>  
>  additionalProperties: true
> diff --git a/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml b/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml
> index ae85f1b39206..c56f2f32d2be 100644
> --- a/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml
> +++ b/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml
> @@ -18,6 +18,13 @@ properties:
>      description: gpio connection to WDT reset pin
>      maxItems: 1
>  
> +  enable-gpios:
> +    description:
> +      GPIOs that gate the reset output of the watchdog. It resets the system
> +      only while all of them are asserted.
> +    minItems: 1
> +    maxItems: 2
> +
>    hw_algo:
>      description: The algorithm used by the driver.
>      oneOf:
> @@ -73,6 +80,7 @@ examples:
>      watchdog {
>          compatible = "linux,wdt-gpio";
>          gpios = <&gpio3 9 GPIO_ACTIVE_LOW>;
> +        enable-gpios = <&gpio3 10 GPIO_ACTIVE_LOW>, <&gpio3 11 GPIO_ACTIVE_LOW>;
>          hw_algo = "toggle";
>          hw_margin_ms = <100000>;
>          hw-min-interval-ms = <1600>;
