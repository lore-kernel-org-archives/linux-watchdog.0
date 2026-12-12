Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098692;
	b=1hWAEPeA305BteYxsLtcTUOwCBlyIhMNKjIeq8UL/huqnYoHocHJrQ+aE0f/EfG4UtUs
	 URIRUwAbhc4zvxatEJdYwShk6dBNZriLbvLCLvmh8fFBZoUzFSD9nFI4VZo4YywBmxsOp
	 Yh027R5b4O380bAT+ERQtvRoGIqzAEXJb54HnT9KFSfGHHKlD0KZ7631vZ2OLc2EULfRi
	 cpcqNf6dK8SmSvn3frbi+ii6/W6h3Dj3bx74+y77CyBA3CwS8peO5+pB3vZi8zX0Rhzqi
	 SAE025eb6Z6JLJ9H1yFyROyjynUazOHrxgUI0l9M4iHCurAs2CtvYkFD+8tWA3LHWvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098692;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=6U5cvwQ2VP1wwcM7GFTcotABHVhCdcnWaZR83eh4t8w=;
	b=ke2reAsODCXP9lwdZ0Gx3afB4n/qpg5iTDLT3jq12eRYwCYalS7Y6Pc/WHIT3vYvN7oY
	 lKjeKje4eYvgQqROP7o1ElJNI+fyNU7psbcKpVVG4EB79ZvbAwUPD/GVaLi7vpsF8xGKK
	 NxFUf0oVSwBU7p45mP0XME6O/GrEHubTdYt6qEp2dMtxMelnlrNEJAVbh+a4p6b7v7nPY
	 dNO4kQejJFY87tnj+DMKVpGVXo52M3X37aqsyBVr6yx4bRYhvjMmLcUuNGqNjT1or7e9Z
	 QIe2iu6NHmEIv+iONVgBW/keiKycxwr8gL7pQtO6bDepKv9KUfKDaNzgwUGih6iD2Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=QU6KR81d;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F166606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 18:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F166606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=QU6KR81d
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id cRO7xdv5dV16IcRSlxUgwu; Sat, 12 Dec 2026 18:04:51 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cRSkxagV0l0cZcRSlxGZxE; Sat, 12 Dec 2026 18:04:51 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b1d8cc3
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=wMNdZWldAAAA:8 a=YwVIej_ei3r7BPA-VRIA:9 a=QEXdDO2ut3YA:10
 a=FUarYpL4UH3yWsho8X8J:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=6U5cvwQ2VP1wwcM7GFTcotABHVhCdcnWaZR83eh4t8w=; b=QU6KR81d+51u
	AVcmqw2swUakeeQTpIJxyrKZ8Omh2+PCZEIsyDsGmtkp8Uz/5aLAdM5bmcGcUSGjI6bjyiolcIOy2
	ylQ/RyVSdJzJWcAeZaQL1MfWIHaJkvFkfz/kliijHl06IDqgG1c+8QT5mXo0oNGlCQ0TUdc3VWibg
	wmJqzBtrXVC1zqEFdLLHzjl1960mTGtSK/SCdhihdeRWVQDf/c8/srwiUQ/5lz9z/D/SZ+fXKbz6u
	/vVKK/Ou1hJimshjAFWUmtQK4yLFYx+UO5C6vZSP3BsDNxfdRjrfHWsg+7CReqk+QbffwPAgZN9O1
	u9cpvUYT/c+oh3CLMX/C/Q==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:53990)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcRSk-00000001Zy9-2V1i;
	Sat, 12 Dec 2026 23:34:50 +0530
Message-ID: <378eda88-9377-49b9-a5a9-f7f63325449b@roeck-us.net>
Date: Sat, 12 Dec 2026 10:04:49 -0800
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/6] watchdog: booke_wdt: clean up stale comments and
 messages
To: Rosen Penev <rosenp@gmail.com>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Kumar Gala <galak@kernel.crashing.org>,
 Timur Tabi <timur@freescale.com>
Cc: Wim Van Sebroeck <wim@iguana.be>, linux-watchdog@vger.kernel.org
References: <20261212094845.605218-1-rosenp@gmail.com>
 <20261212094845.605218-7-rosenp@gmail.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261212094845.605218-7-rosenp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcRSk-00000001Zy9-2V1i
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:53990
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 8
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfG7ZjVFU1Gir/d1sB8IRyZoN+eQxFXvDIdL8Z+XOZ6UsnAEd+twZLBiRwedEzVS/Wqe2ej+aEuLcLhTRnSuOgBYCmV3rWokVDBJ11LeeIzJCDDSxiYsQ
 EKH+VSHeIQFGvDQ+gcgnKwULVvcImnOEeEARVoz/W7bk8zKHz0jTCgR6A0H3vx0RgSOjm5U3PST1vL5PGf2roIFx6bl59j9GUhlzL4o0uf2AcI7RbJewhHq9

On 12/12/26 01:48, Rosen Penev wrote:
> The comment at the top refers to wdt and wdt_period kernel parameters,
> which do not exist anymore, and so does the Kconfig help of the default
> period. The period values on 4xx are not explained anywhere.
> 
> Describe the booke_wdt_enabled and booke_wdt_period parameters and the
> 4xx periods, drop the outdated maintainer line, the "driver loaded"
> message and the MODULE_ALIAS() that matches the module name.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>   drivers/watchdog/Kconfig     |  6 ++++--
>   drivers/watchdog/booke_wdt.c | 16 ++++++----------
>   2 files changed, 10 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
> index f72a11b407d5..b4d1bf401292 100644
> --- a/drivers/watchdog/Kconfig
> +++ b/drivers/watchdog/Kconfig
> @@ -2130,9 +2130,11 @@ config BOOKE_WDT_DEFAULT_TIMEOUT
>   	  position represented by this number transitions from zero to one.
>   
>   	  For Freescale Book-E processors, this is a number between 1 and 63.
> -	  For other Book-E processors, this is a number between 0 and 3.
> +	  For 4xx processors, this is the TCR[WP] value between 0 and 3, a
> +	  period of 2^(21 + 4 * value) time base clocks.
>   
> -	  The value can be overridden by the wdt_period command-line parameter.
> +	  The value can be overridden by the booke_wdt.booke_wdt_period
> +	  parameter.

Changes here should be part of patch 3, at least if max_hw_heartbeat_ms
is used.

>   
>   config MEN_A21_WDT
>   	tristate "MEN A21 VME CPU Carrier Board Watchdog Timer"
> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
> index a02527f811dc..883b23a8f4a1 100644
> --- a/drivers/watchdog/booke_wdt.c
> +++ b/drivers/watchdog/booke_wdt.c
> @@ -3,7 +3,6 @@
>    * Watchdog timer for PowerPC Book-E systems
>    *
>    * Author: Matthew McClintock
> - * Maintainer: Kumar Gala <galak@kernel.crashing.org>
>    *
>    * Copyright 2005, 2008, 2010-2011 Freescale Semiconductor Inc.
>    */
> @@ -19,15 +18,14 @@
>   #include <asm/reg_booke.h>
>   #include <asm/time.h>
>   
> -/* If the kernel parameter wdt=1, the watchdog will be enabled at boot.
> - * Also, the wdt_period sets the watchdog timer period timeout.
> - * For E500 cpus the wdt_period sets which bit changing from 0->1 will
> - * trigger a watchdog timeout. This watchdog timeout will occur 3 times, the
> - * first time nothing will happen, the second time a watchdog exception will
> - * occur, and the final time the board will reset.
> +/*
> + * booke_wdt.booke_wdt_enabled=1 starts the watchdog at boot, and
> + * booke_wdt.booke_wdt_period selects its period: the time base bit whose
> + * change from 0 to 1 is a watchdog event on e500, the TCR[WP] value on 4xx.
> + * The first event after a ping does nothing, the second one raises a
> + * watchdog exception, and the third one resets the board.

I think any changes here should also be part of patch 3,
at least if max_hw_heartbeat_ms is used. In that case, booke_wdt_period
would become virtual and is no longer associated with the actual watchdog
behavior, so this would have to be reworded.

Thanks,
Guenter

>    */
>   
> -
>   /*
>    * The driver builds for e500 and for 44x/47x only. TCR[WRC] cannot be
>    * cleared once it is set, so the watchdog can only be stopped by setting a
> @@ -305,7 +303,6 @@ static int __init booke_wdt_init(void)
>   	unsigned long running = 0;
>   	int ret = 0;
>   
> -	pr_info("powerpc book-e watchdog driver loaded\n");
>   	booke_wdt_info.firmware_version = cur_cpu_spec->pvr_value;
>   
>   	/*
> @@ -353,6 +350,5 @@ static int __init booke_wdt_init(void)
>   module_init(booke_wdt_init);
>   module_exit(booke_wdt_exit);
>   
> -MODULE_ALIAS("booke_wdt");
>   MODULE_DESCRIPTION("PowerPC Book-E watchdog driver");
>   MODULE_LICENSE("GPL");

