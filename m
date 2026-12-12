Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098084;
	b=1Z7dcyC5YL/ZNkGUH9RBFFq7IWejNYS/InkgmJ2WLLMQ1Q+XhthuOnCMPE/JhGIneWG6
	 bN9gU5TzlE2eTOV4pCmQ4n860TMusgil44NxGSJ5CJWN8DTI+XVzUWcnT43JFaOfpqk9X
	 xYPrQYoelXkGYsYr840s3uByBAMKfL+f2CeiunFRt659gPkb/QfFhP6h7AjT3HQRtnSjz
	 67LnwQsfV1/27C1cUjclPAA/12kBpDRgMitIByoHjYXcHpI+cn65Lkha9vT2J4FxTQ5S1
	 3jwIMWqJGUO2XxOEk9yc9TQ+3VUA5wmzJBkox4GlYt75O/sM5DmNK7fUhs3FlQsN/Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098084;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=XEupbRx5j2f254wcx50uCysKIibrEs/OIrrymSgBVi4=;
	b=xPhJS20VqkJomcHk8F5vL4oL+pqudVVkupJMnJ2ChVDCP5x55f3S8cydW2Z8AI1nlVXN
	 BowuRh/6kwJirfmVA8KThWvgq2CeNM+VNB9zJG93TvVrD8SDNegFHvNrw4MUR6wQyWkvj
	 j0xb7DqIoQDTXRzDDIiQt9MwL7bQaF5g8Bg24UDbQgOTWbBj9CUJ7WwYutyEgqLM0jyIU
	 dbvsncBO6G0FDbn3Zwhm1nH5ZVd3QaAK1vkt8krtAUPpg8goY+h/C0qew0v/KMUE2qHrP
	 HiEdCOtsAxjL9qsunBq8B2PLbLcC0/MkZZhQ8tzYUbeeTM+c9R6ziy5GRw0bQz2kPkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=2GhhgAIg;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C70B6606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 17:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C70B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=2GhhgAIg
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id cQS4xs6O1X1kwcRIxxQUdH; Sat, 12 Dec 2026 17:54:43 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cRIwxa8HFqJ31cRIxxCaCb; Sat, 12 Dec 2026 17:54:43 +0000
X-Authority-Analysis: v=2.4 cv=X5VSKHTe c=1 sm=1 tr=0 ts=6b1d8a63
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=4KqvzrfCDW0Eaup_dzwA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=XEupbRx5j2f254wcx50uCysKIibrEs/OIrrymSgBVi4=; b=2GhhgAIgkXOI
	OZAePto471OhivMmTivYmZv9OQr4LEN9c1Utm4iwfB3bjw4emi0BqXBPrapGa+JUzCKK04ICRsJZR
	g5B5Sdb2xpwApbbvhX3Gp8SbdhJB41HYOdzA3T8DhQjuQKi+jb0cfdhRHVaP464CKu2DcwRjelreN
	A2phVnoaSOWg7bfoT1T7kRaXkP5S0p3JIiZ2nh2l43vTbgHm7zb/aK+vRjv4BZcFW/92hJcVRNl3N
	7jbYY+dTJIMvqH3d0uHtTeJ/gKl3QFyszbb7h4So3gI2l4M7kb/mST/O/UTvnnwbGxBA2X9cYZiBR
	yLrddi1qdEWm1r3FGAOHdA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:53148)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcRIw-00000001VXl-2d5v;
	Sat, 12 Dec 2026 23:24:42 +0530
Message-ID: <0afa21e6-942c-4f17-8422-1bbdf0d93989@roeck-us.net>
Date: Sat, 12 Dec 2026 09:54:41 -0800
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
Subject: Re: [PATCH v4 5/6] watchdog: booke_wdt: tell the watchdog core about
 a running watchdog
To: Rosen Penev <rosenp@gmail.com>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Kumar Gala <galak@kernel.crashing.org>,
 Timur Tabi <timur@freescale.com>
Cc: Wim Van Sebroeck <wim@iguana.be>, linux-watchdog@vger.kernel.org
References: <20261212094845.605218-1-rosenp@gmail.com>
 <20261212094845.605218-6-rosenp@gmail.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261212094845.605218-6-rosenp@gmail.com>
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
X-Exim-ID: 1xcRIw-00000001VXl-2d5v
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:53148
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 63
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfAGILhYc3HU3FWI82tMVf4S9fp1OYt6fEDWrgsO8fES/wB5sZt9iThF5oxCf9AlfIgLh15SpjVVdU+rkIn+68HOMvSSkEY9uanmSQBlEFxLpEzL03gSu
 m7//kynfhvK/wyxdk04dbWU72WXyWgVSe0GQbu8YH6ukcNy7ZLvR3P4b/TClxjnGZJ3BDF0h63BfaBJCts6edxqz+WjyQPdy8gztb+0QaLbDaC7SUJoYxrz9

On 12/12/26 01:48, Rosen Penev wrote:
> With booke_wdt_enabled=1 the driver starts the watchdog at boot, and a
> bootloader or a previous kernel (kexec) can leave it running, but the
> driver does not set WDOG_HW_RUNNING. The watchdog core then does not
> ping it until userspace opens the device, and the board resets if that
> takes longer than the timeout.
> 
> TCR[WRC] cannot be cleared once set, so a set TCR[WRC] means the
> watchdog was started. On e500 the stop sequence leaves it set with
> period 0, which practically never expires, so that does not count as
> running there. TCR is per CPU, and a bootloader may only start the
> watchdog on one of them, so check all CPUs.
> 
> If the watchdog runs, start it again, so that every CPU gets the period,
> TCR[WIE] and a reset type, and set WDOG_HW_RUNNING, so the core pings it
> until it is opened. Opening the device then only pings it. Do not
> change a reset type that is already set, and only write the period in
> set_timeout() while the watchdog runs, as on e500 that would start a
> stopped watchdog again, for example when the driver is reloaded.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>   drivers/watchdog/booke_wdt.c | 41 +++++++++++++++++++++++++++++++++---
>   1 file changed, 38 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
> index 6974d4e76059..a02527f811dc 100644
> --- a/drivers/watchdog/booke_wdt.c
> +++ b/drivers/watchdog/booke_wdt.c
> @@ -169,7 +169,10 @@ static void __booke_wdt_enable(void *data)
>   	__booke_wdt_ping(NULL);
>   	val = mfspr(SPRN_TCR);
>   	val &= ~WDTP_MASK;
> -	val |= (TCR_WIE|TCR_WRC(WRC_CHIP)|WDTP(sec_to_period(wdog->timeout)));
> +	val |= TCR_WIE | WDTP(sec_to_period(wdog->timeout));
> +	/* Keep the reset type set by the bootloader or a previous kernel */
> +	if (!(val & TCR_WRC_MASK))
> +		val |= TCR_WRC(WRC_CHIP);
>   
>   	mtspr(SPRN_TCR, val);
>   }
> @@ -232,7 +235,12 @@ static int booke_wdt_set_timeout(struct watchdog_device *wdt_dev,
>   		timeout = period_to_sec(sec_to_period(timeout));
>   
>   	wdt_dev->timeout = timeout;
> -	booke_wdt_set(wdt_dev);
> +	/*
> +	 * On e500 a stopped watchdog keeps TCR[WRC] set, so writing the
> +	 * period would start it again. booke_wdt_start() sets the period.
> +	 */
> +	if (watchdog_active(wdt_dev) || watchdog_hw_running(wdt_dev))
> +		booke_wdt_set(wdt_dev);
>   
>   	return 0;
>   }
> @@ -271,6 +279,22 @@ static void __booke_wdt_clear_reset(void *data)
>   	}
>   }
>   
> +/*
> + * TCR[WRC] cannot be cleared once set, so a set TCR[WRC] means the watchdog
> + * was started, by the bootloader, a previous kernel or this driver before it
> + * was reloaded. Where WDT_CAN_STOP, a stopped watchdog has period 0, which
> + * practically never expires.
> + */
> +static void __booke_wdt_check_running(void *data)
> +{
> +	unsigned long *running = data;
> +	u32 val = mfspr(SPRN_TCR);
> +
> +	if ((val & TCR_WRC_MASK) &&
> +	    (!WDT_CAN_STOP || (val & WDTP_MASK)))
> +		set_bit(0, running);

Another use of set_bit() instead of just writing a value.
If that is needed for some reason, it warrants an explanation.

Thanks,
Guenter

> +}
> +
>   static void __exit booke_wdt_exit(void)
>   {
>   	watchdog_unregister_device(&booke_wdt_dev);
> @@ -278,6 +302,7 @@ static void __exit booke_wdt_exit(void)
>   
>   static int __init booke_wdt_init(void)
>   {
> +	unsigned long running = 0;
>   	int ret = 0;
>   
>   	pr_info("powerpc book-e watchdog driver loaded\n");
> @@ -296,6 +321,9 @@ static int __init booke_wdt_init(void)
>   			booke_wdt_dev.bootstatus = WDIOF_CARDRESET;
>   	}
>   
> +	/* TCR is per CPU, and a bootloader may only start it on one of them */
> +	on_each_cpu(__booke_wdt_check_running, &running, 1);
> +
>   	if (booke_wdt_period < MIN_WDT_PERIOD ||
>   	    booke_wdt_period > MAX_WDT_PERIOD) {
>   		pr_warn("invalid booke_wdt_period %d, using %d\n",
> @@ -307,8 +335,15 @@ static int __init booke_wdt_init(void)
>   	booke_wdt_set_timeout(&booke_wdt_dev,
>   			      max(period_to_sec(booke_wdt_period), 1U));
>   	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
> -	if (booke_wdt_enabled)
> +
> +	/*
> +	 * Start a running watchdog again, to set it up the same way on all
> +	 * CPUs, and let the watchdog core ping it until it is opened.
> +	 */
> +	if (booke_wdt_enabled || running) {
>   		booke_wdt_start(&booke_wdt_dev);
> +		set_bit(WDOG_HW_RUNNING, &booke_wdt_dev.status);
> +	}
>   
>   	ret = watchdog_register_device(&booke_wdt_dev);
>   

