Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094803;
	b=0dQUPwHK89rftTlzyNL2xZ1T523GUl1GreHLCQwo77vqn2qYEw3dnxyCgrEEjTQLm8fk
	 cSccygh+LjWrc4v/2MfyLSac1mryp/LhdLmElCLlj6xEJ9hfl+pDjTSQJXhuWRN/LlZ6a
	 IKEt4qlR6TmRg407g2ugGLVgb5USnoOQp2H+7nh1n838lKvHL0Bwp4cTa6ZIbrVKUYs39
	 dsBj4snGKgYOIDcAPVmdZTeOHBdfvQJRpMLELdrDacZjxgTlwYZo0pk41dr+wf0+Yy6wm
	 euzqejW+6tBRymFX38YcIUIKskd21n+8F7igI4pnISiNVzjs2RGTDWcM9NLdLUmDuQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094803;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=zjJSSyTNdXTHfNUCdA6ycuJXtBkq6qUh8wMS2Kt2m3c=;
	b=kE3omsd4qZHE3c20sbh3bkngRAvvM5tFs2BD9oViKqAQCrEcBDHEVIBdo+2Ui7chLYph
	 H6a1IOKlU+mz0pxu352w4wwZv6Z6wfeSSsOMVf1DuNDOr0InyRQ3BvusFevYQ3EABn1Mk
	 hKBPM4/PNVoLanNkcqHW21qf+K8y+AQx7LSq5iPb0D/0W0Qzi+lJA6o/7ewKsrkpJbUvD
	 3mtWGTgLONXi8Qtgf6xbx4lMhh7m4ifUmazTUYlIZk+38H56p9qHAzJhc4ZdSwsOFL4sY
	 FgekD8RhDHNXznwAikj5OPe9xaDfWGtEl7j49xRVwonikZ5OkCmEh13GkFDaCSAW0Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=YCbtDzcJ;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D0E606A32F
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 17:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8D0E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=YCbtDzcJ
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id cFDGxnpHCyb4YcQS2xVdqo; Sat, 12 Dec 2026 17:00:02 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cQS1x2JDO2M28cQS1xztME; Sat, 12 Dec 2026 17:00:02 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b1d7d92
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=xRpeG1RAL5NQ1_0j4sUA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=zjJSSyTNdXTHfNUCdA6ycuJXtBkq6qUh8wMS2Kt2m3c=; b=YCbtDzcJmPzi
	EWk7j42RtXTOP5ER33yIYvBi747ZyhQL5OQbC1B9063rMvvykvNTfKOBamW0kIPUk25q6mncKKWAk
	0A2RTW6OWVTXTNlX3zR8yzdcknqLhRMxUALbHRP2yAZHJAGIIJgOzJUVw1nVHnKrOhxRIyxRey+pw
	RXzg2o7ay3CUqxABiTYW8MlYgPWNsexb/jiguKGs5LtyNhohbP9HS+M9mzu1nemL/pu1kgrZ6FLWy
	31dMJplFgQd33YFZ3+s87l2KgM+FUzA5KN1Kr2gOsFOXyGPM/rKi3C3JSoxQvMva1LT+1NTPVB50E
	KdFVn6j65wkJ4wQtwolezA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:54810)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcQS1-000000016BZ-1DXb;
	Sat, 12 Dec 2026 22:30:01 +0530
Message-ID: <a739d658-4317-4edb-a8b5-54057225a25d@roeck-us.net>
Date: Sat, 12 Dec 2026 09:00:00 -0800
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
Subject: Re: [PATCH v4 3/6] watchdog: booke_wdt: use seconds for the timeout
 on 4xx
To: Rosen Penev <rosenp@gmail.com>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Kumar Gala <galak@kernel.crashing.org>,
 Timur Tabi <timur@freescale.com>
Cc: Wim Van Sebroeck <wim@iguana.be>, linux-watchdog@vger.kernel.org
References: <20261212094845.605218-1-rosenp@gmail.com>
 <20261212094845.605218-4-rosenp@gmail.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261212094845.605218-4-rosenp@gmail.com>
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
X-Exim-ID: 1xcQS1-000000016BZ-1DXb
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:54810
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfD1jEL7vvgTKzKWuVSAO3MNwaI7wu8NKet58AJW/vpM75HSXRtDcjgtscoSawvRZVY+IA5maqvgy4mDZVCnZZFVqhFFWpYQ3rPAFSi5YR4hiRIzylJED
 7XwOa98MCWH5268cx8LMQxrBP++XrV/U6+0xSkC8g7rxpUdmw2nvT8ao+0xHtF46KbOaSGl55vOQFzHCT7moHqh2V+hCNG4pOeSNQgAoig88HfZvMkftmEqv

On 12/12/26 01:48, Rosen Penev wrote:
> On 4xx the driver passes the timeout in seconds straight through as the
> TCR[WP] period index, so the timeout is 1 to 3 "seconds". The 440 core
> manuals (PPC440x5, 440x6, 440) define the periods as 2^21, 2^25, 2^29 and
> 2^33 time base clocks, and the board resets two to three periods after
> the last ping. On a Meraki MX60 (APM82181, 800 MHz time base) the
> measured periods match: 2.6 ms, 42 ms, 0.67 s and 10.7 s. A timeout of
> "3" is really 21 to 32 seconds there, and userspace that asks for one or
> two seconds gets a reset within 0.1 or 2 seconds. procd asks for 30
> seconds, which fails with -EINVAL.
> 
> Convert between seconds and periods with the time base frequency. Use
> one period as the hardware timeout: the watchdog exception comes one to
> two periods after the last ping, so a ping within the timeout, from the
> watchdog core or from userspace, always comes before it, and the board
> resets two to three timeouts after the last ping. Use the shortest
> period whose hardware timeout is at least the requested timeout, and
> report the hardware timeout as the timeout. Set max_hw_heartbeat_ms to
> the longest hardware timeout instead of a maximum timeout, so the
> watchdog core handles longer timeouts. At an 800 MHz time base, timeouts
> of one to 10 seconds use period 3 and report 10, and longer timeouts are
> handled by the core, which pings every 5.4 seconds. The
> booke_wdt_period parameter still selects the initial period, except that
> periods shorter than the one second minimum timeout are rounded up to
> it. Check its range, as larger values now overflow the conversion
> (period 0 already did on e500, so its Kconfig range now starts at 1).
> 
> The 47x cores use the same code, but I could not find their TCR[WP]
> definition, so the 47x periods are unverified.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>   drivers/watchdog/Kconfig     |  4 +--
>   drivers/watchdog/booke_wdt.c | 56 ++++++++++++++++++++++++++++++++----
>   2 files changed, 53 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
> index f65b1e487373..f72a11b407d5 100644
> --- a/drivers/watchdog/Kconfig
> +++ b/drivers/watchdog/Kconfig
> @@ -2121,7 +2121,7 @@ config BOOKE_WDT_DEFAULT_TIMEOUT
>   	int "PowerPC Book-E Watchdog Timer Default Timeout"
>   	depends on BOOKE_WDT
>   	default 38 if PPC_E500
> -	range 0 63 if PPC_E500
> +	range 1 63 if PPC_E500
>   	default 3 if !PPC_E500
>   	range 0 3 if !PPC_E500
>   	help
> @@ -2129,7 +2129,7 @@ config BOOKE_WDT_DEFAULT_TIMEOUT
>   	  Book-E watchdog driver.  A watchdog "event" occurs when the bit
>   	  position represented by this number transitions from zero to one.
>   
> -	  For Freescale Book-E processors, this is a number between 0 and 63.
> +	  For Freescale Book-E processors, this is a number between 1 and 63.
>   	  For other Book-E processors, this is a number between 0 and 3.
>   
>   	  The value can be overridden by the wdt_period command-line parameter.
> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
> index 3565e7d55427..6f4de76406c9 100644
> --- a/drivers/watchdog/booke_wdt.c
> +++ b/drivers/watchdog/booke_wdt.c
> @@ -10,6 +10,7 @@
>   
>   #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>   
> +#include <linux/math64.h>
>   #include <linux/module.h>
>   #include <linux/smp.h>
>   #include <linux/stringify.h>
> @@ -96,21 +97,54 @@ static unsigned int sec_to_period(unsigned int secs)
>   	return 0;
>   }
>   
> +#define MIN_WDT_PERIOD		1
> +#define MAX_WDT_PERIOD		63
>   #define MAX_WDT_TIMEOUT		period_to_sec(1)
> +#define MAX_HW_HEARTBEAT_MS	0
>   
>   #else /* CONFIG_PPC_E500 */
>   
> +/*
> + * TCR[WP] selects time base bit 2^(21 + 4 * WP), so the watchdog period is
> + * 2^21, 2^25, 2^29 or 2^33 time base clocks. The first watchdog event after
> + * a ping comes up to one period later and only sets TSR[ENW], the second one
> + * sets TSR[WIS] and raises the watchdog exception, and the third one resets
> + * the board. The exception thus comes one to two periods after the last
> + * ping, and the reset two to three periods.
> + *
> + * Use one period as the hardware timeout: a ping within it always comes
> + * before the second event, so neither the watchdog core nor userspace
> + * pinging in time raises the exception, and the board resets two to three
> + * timeouts after the last ping.
> + */
> +#define MIN_WDT_PERIOD		0
> +#define MAX_WDT_PERIOD		3
> +
> +static unsigned int period_to_ms(unsigned int period)
> +{
> +	return div_u64(1000ULL << (21 + 4 * period), ppc_tb_freq);
> +}
> +
>   static unsigned long long period_to_sec(unsigned int period)
>   {
> -	return period;
> +	return period_to_ms(period) / 1000;
>   }
>   
> +/* Shortest period with a hardware timeout of at least secs */
>   static unsigned int sec_to_period(unsigned int secs)
>   {
> -	return secs;
> +	unsigned int period;
> +
> +	for (period = 0; period < MAX_WDT_PERIOD; period++)
> +		if (period_to_ms(period) >= secs * 1000)
> +			break;
> +
> +	return period;
>   }
>   
> -#define MAX_WDT_TIMEOUT		3	/* from Kconfig */
> +/* Longer timeouts are handled by the watchdog core */
> +#define MAX_WDT_TIMEOUT		0
> +#define MAX_HW_HEARTBEAT_MS	period_to_ms(MAX_WDT_PERIOD)
>   
>   #endif /* !CONFIG_PPC_E500 */
>   
> @@ -210,6 +244,10 @@ static int booke_wdt_stop(struct watchdog_device *wdog)
>   static int booke_wdt_set_timeout(struct watchdog_device *wdt_dev,
>   				 unsigned int timeout)
>   {
> +	/* Report the hardware timeout if the core does not handle it */
> +	if (timeout * 1000 <= wdt_dev->max_hw_heartbeat_ms)
> +		timeout = period_to_sec(sec_to_period(timeout));
> +

This is not the purpose of max_hw_heartbeat_ms. Its purpose is to
disconnect wdt_dev->timeout from the hardware timeout, not to enforce it.
With max_hw_heartbeat_ms set, the watchdog core pings the watchdog as
needed if the userspace visible timeout (wdt_dev->timeout) is larger
than max_hw_heartbeat_ms.

The above can be accomplished by setting max_timeout and not setting
max_hw_heartbeat_ms, without driver internal check.

In other words, if you want user space to be bound by the maximum
hardware timeout, for whatever reason, don't use max_hw_heartbeat_ms
and don't depend on the capabilities it provides.

Guenter

>   	wdt_dev->timeout = timeout;
>   	booke_wdt_set(wdt_dev);
>   
> @@ -275,10 +313,18 @@ static int __init booke_wdt_init(void)
>   			booke_wdt_dev.bootstatus = WDIOF_CARDRESET;
>   	}
>   
> +	if (booke_wdt_period < MIN_WDT_PERIOD ||
> +	    booke_wdt_period > MAX_WDT_PERIOD) {
> +		pr_warn("invalid booke_wdt_period %d, using %d\n",
> +			booke_wdt_period, CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT);
> +		booke_wdt_period = CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT;
> +	}
> +
> +	booke_wdt_dev.max_timeout = MAX_WDT_TIMEOUT;
> +	booke_wdt_dev.max_hw_heartbeat_ms = MAX_HW_HEARTBEAT_MS;
>   	booke_wdt_set_timeout(&booke_wdt_dev,
> -			      period_to_sec(booke_wdt_period));
> +			      max(period_to_sec(booke_wdt_period), 1ULL));
>   	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
> -	booke_wdt_dev.max_timeout = MAX_WDT_TIMEOUT;
>   	if (booke_wdt_enabled)
>   		booke_wdt_start(&booke_wdt_dev);
>   

