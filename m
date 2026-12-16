Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435429;
	b=ZUoNMAsbM72Xbm73fEICKjYO+hgQ/dbAhE5pvgeZzwJvjaYy1aUGksRE6c7CsLqxTUn+
	 6CPHsymWaqtehq5QmNwl+MIZeobNtaad0e06gQa1018hh60iAksv4H9B5MIPFD4+Ugt+L
	 MOyJE/F94xBdd2Qvj2figCrw7dcnsl9tO1to6JuulMsCM8kAf5p96G2noRa/EJtPT/0R/
	 0MS7GZh03qJYoTXrD2tRnVcCZGX0yzrv4HoRGLCIWgqETpoIf5aAsK6K9G0nEAFmR1a6b
	 yf5gjt1xQsIiZEdbwOIIlrKbK1ceRglQoLjLhgDXjJ1qwbVQXQOvndYYFD5uGDRdEVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435429;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=16x9uWiCryUp90hvaHFyzy285qzpBVNOToqfDPDYToI=;
	b=QTtt+nmr2y/Fva1uyFhahjxALq3JSdAn/2Vu5GpRojNw/J+zvkE4Y15E7K/XOwIXdWCO
	 EIpfL0EQ6fu3HFTfk05hUy4JXYLYjlXtCOeB0qv6clNJzr0MYn/vKt+i5hUCvHSPb19nR
	 xtcIu5GiZmD/eI6bCGBPq/hDqNB8mXTuO2J8FeJkBfVx1uo3CCg1irRR/OORuvFuYWjt/
	 0MSHaIAKJma0N2dh9aVlsVC4tf1Qb8sTj4tpj9CIQlOgwKSJRuQGON0pkvQFMUWFFdalJ
	 voSbUXor4tNuZTbYbx07BO2IFwYk0UL4BZDmrFLbPvIeLYpF6s2P7HWlS2xGCu80qYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=LI7WvCoQ;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80911606A32E
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 15:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80911606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=LI7WvCoQ
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id dqU9xxaNXV16Idr3zxxvoB; Wed, 16 Dec 2026 15:37:07 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dr3wxuAQcI1BWdr3xxGiuo; Wed, 16 Dec 2026 15:37:05 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b22b022
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=0UgWu4uczyRcPy-FCtsA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=16x9uWiCryUp90hvaHFyzy285qzpBVNOToqfDPDYToI=; b=LI7WvCoQLusQ
	nnog+2Ao5FIdNidf+EwY5+HWOZeKke+q86o5pXaJlyfEp+FKqlqW+64KKNuTihQoIvnX8uUzkQp4Y
	mo8l2WmqwK5WWD4Q+zVRRuXv39BVMcZEeUN7sM8IIBJgKdoOvO4iIif1yFvjHK03HxA0iN5n5RKmv
	pAu2bI19pKa+haV7z7fineJmmI93yUNsYSibCgKruYsvyo0UXv3SCUMZ+kN07vUdRikL+a4/+HS0W
	EwKdxaXfhNvmUXSabcXzWdVCWLL8IJaKCm7WCy/h+JkGI9aF/W83abjWWhZ1X4+IIoHjEsGdWMipL
	w9suXH/9lYszuMtCyjicUg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:57016)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdr3v-00000002y7F-2YEt;
	Wed, 16 Dec 2026 21:07:03 +0530
Message-ID: <23731d20-c205-40c5-b0d4-e166c04f52db@roeck-us.net>
Date: Wed, 16 Dec 2026 07:37:01 -0800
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
Subject: Re: [PATCH v4 2/2] watchdog: gpio: Support enable GPIOs
To: sashiko-reviews@lists.linux.dev, Anatoliy Oleinikov <admin@wizle.tech>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-watchdog@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261215-gpio-wdt-enable-gpios-v4-0-864dc3536a14@wizle.tech>
 <20261215-gpio-wdt-enable-gpios-v4-2-864dc3536a14@wizle.tech>
 <sashiko-outbox-269993@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-269993@kernel.org>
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
X-Exim-ID: 1xdr3v-00000002y7F-2YEt
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:57016
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 31
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfKjSoSxTHyIroCUScn7zDH2nZ2YSSfRQhY73PXERZBoa/AOLLUggZKMnCBVYlFQwZwMh4xvbk5EZq9HawbT6bFLgLESMe4Z3R/X76Bt2KzcTnAHEmNcr
 I6N5h3dokrjD2cb679o7ZJd//3R62Y21x2435WJ8vqIIhCL0y7bxb3RbBptnxOvb+SJEEoUHSqpFtgsTMTiANQFNStI8IjEXAn83iT9gmZaG7G3QN4v/VLq4

On 12/14/26 20:45, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] watchdog: gpio: gpio_wdt_start() leaks WDOG_HW_RUNNING on
>    enable error
> - [Medium] watchdog: gpio: stale priv->enabled after partial
>    gpio_wdt_stop() error
> - [Low] watchdog: gpio: unchecked feed GPIO errors before asserting
>    enable-gpios
> --

Please fix.

Thanks,
Guenter

> 
> commit 674ef42d116d6dfab99d22d9fed7381e9e3d7a36
> Author: Anatoliy Oleinikov <admin@wizle.tech>
> 
> watchdog: gpio: Support enable GPIOs
> 
> This patch adds optional enable-gpios support to the GPIO watchdog driver,
> asserting the enable lines after feeding the watchdog and deasserting them
> before stopping it, serialized with a driver mutex.
> 
>> diff --git a/drivers/watchdog/gpio_wdt.c b/drivers/watchdog/gpio_wdt.c
>> index 4f4f9e9a70312..ba0ef84df98d5 100644
>> --- a/drivers/watchdog/gpio_wdt.c
>> +++ b/drivers/watchdog/gpio_wdt.c
> 
> [ ... ]
> 
>> +static int gpio_wdt_set_enable(struct gpio_wdt_priv *priv, bool value)
>> +{
>> +	int err, ret = 0;
>> +
>> +	if (!priv->enable)
>> +		return 0;
>> +
>> +	/* Drive all lines even if one fails, and report the first error */
>> +	for (unsigned int i = 0; i < priv->enable->ndescs; i++) {
>> +		err = gpiod_direction_output(priv->enable->desc[i], value);
>> +		if (err && !ret)
>> +			ret = err;
>> +	}
>> +
>> +	if (!ret)
>> +		priv->enabled = value;
>> +
>> +	return ret;
>> +}
> 
> [Severity: Medium]
> Can priv->enabled stay true after a partial failure in gpio_wdt_stop()?
> 
> With two enable-gpios, if gpio_wdt_set_enable(priv, false) succeeds on one
> line and fails on the other, that line is deasserted in hardware while
> priv->enabled remains true.  Since the watchdog only resets the system
> when all enable lines are asserted, the reset output is now disarmed.
> 
> gpio_wdt_stop() still returns the error so the core keeps WDOG_ACTIVE and
> WDOG_HW_RUNNING set, and later gpio_wdt_ping() calls skip
> gpio_wdt_set_enable(priv, true).  Clearing priv->enabled whenever value is
> false would let the next ping re-assert all enable lines.
> 
> [ ... ]
> 
>> -static int gpio_wdt_ping(struct watchdog_device *wdd)
>> +static void gpio_wdt_feed(struct gpio_wdt_priv *priv)
>>   {
>> -	struct gpio_wdt_priv *priv = watchdog_get_drvdata(wdd);
>> -
>>   	switch (priv->hw_algo) {
>>   	case HW_ALGO_TOGGLE:
>>   		/* Toggle output pin */
>> @@ -64,19 +87,46 @@ static int gpio_wdt_ping(struct watchdog_device *wdd)
>>   		gpiod_set_value_cansleep(priv->gpiod, 0);
>>   		break;
>>   	}
>> -	return 0;
>>   }
>>   
>> -static int gpio_wdt_start(struct watchdog_device *wdd)
>> +static int gpio_wdt_ping(struct watchdog_device *wdd)
>>   {
>>   	struct gpio_wdt_priv *priv = watchdog_get_drvdata(wdd);
>>   
>> +	guard(mutex)(&priv->lock);
>> +
>> +	/* The reboot notifier may have stopped the watchdog under a pending ping */
>> +	if (!priv->running)
>> +		return 0;
>> +
>> +	gpio_wdt_feed(priv);
>> +
>> +	/* A watchdog running since probe is enabled once the core feeds it */
>> +	if (!priv->enabled)
>> +		return gpio_wdt_set_enable(priv, true);
>> +
>> +	return 0;
>> +}
> 
> [Severity: Low]
> Should gpio_wdt_feed() and gpio_wdt_run() check the return values of
> gpiod_set_value_cansleep() and gpiod_direction_output() before
> gpio_wdt_set_enable(priv, true) is called?
> 
> If driving priv->gpiod fails (for example on an I2C or SPI GPIO expander),
> both gpio_wdt_ping() and gpio_wdt_start() still assert enable-gpios,
> arming the reset gate of an unfed watchdog and risking an immediate board
> reset.
> 
>> +static void gpio_wdt_run(struct gpio_wdt_priv *priv)
>> +{
>>   	priv->state = 0;
>>   	gpiod_direction_output(priv->gpiod, priv->state);
>> +	gpio_wdt_feed(priv);
>> +	priv->running = true;
>> +
>> +	set_bit(WDOG_HW_RUNNING, &priv->wdd.status);
>> +}
>> +
>> +static int gpio_wdt_start(struct watchdog_device *wdd)
>> +{
>> +	struct gpio_wdt_priv *priv = watchdog_get_drvdata(wdd);
>>   
>> -	set_bit(WDOG_HW_RUNNING, &wdd->status);
>> +	guard(mutex)(&priv->lock);
>>   
>> -	return gpio_wdt_ping(wdd);
>> +	gpio_wdt_run(priv);
>> +
>> +	return gpio_wdt_set_enable(priv, true);
>>   }
> 
> [Severity: High]
> Does gpio_wdt_start() leak WDOG_HW_RUNNING when gpio_wdt_set_enable(priv,
> true) fails?
> 
> gpio_wdt_run() sets WDOG_HW_RUNNING, sets priv->running, and drives
> priv->gpiod before gpio_wdt_set_enable(priv, true) is called.  On error,
> watchdog_open() sees the failure after snapshotting hw_running as false,
> drops its module reference, and skips get_device(&wd_data->dev).
> 
> WDOG_HW_RUNNING is then left set with _WDOG_DEV_OPEN clear and no extra
> references held.  When the device is later unregistered,
> watchdog_cdev_unregister() performs an unbalanced module_put() and
> put_device(&wd_data->dev):
> 
> drivers/watchdog/watchdog_dev.c:watchdog_cdev_unregister() {
>      ...
> 	if (hw_running && !test_bit(_WDOG_DEV_OPEN, &wd_data->status)) {
> 		module_put(wdd->ops->owner);
> 		put_device(&wd_data->dev);
> 	}
> 	wd_data->wdd = NULL;
> 	wdd->wd_data = NULL;
> 	mutex_unlock(&wd_data->lock);
>      ...
> 	put_device(&wd_data->dev);
> }
> 
> That underflows the module refcount and frees wd_data while wd_data->lock
> is still held, causing a use-after-free and double put_device().  Hardware
> is also left partially started with priv->running true, priv->gpiod
> driven, and any earlier enable line still asserted.
> 
> Since watchdog_start() already sets WDOG_HW_RUNNING when ops->start()
> succeeds, setting WDOG_HW_RUNNING only on the probe always_running path
> and rolling back priv->running, priv->gpiod, and any asserted enable lines
> on error would avoid this.
> 

