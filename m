Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354364;
	b=t43F8qrA0XpvLgEkazfQLaN1rNZLrFh2p6uzYHm7FxSI/RXFLvIOF/BdeU+b8gpfFrUr
	 bL5f+nZxBzO91FJ/GIgEfrHa9GhO8m+h2a7+FBfNMZaFgaHEdygMp/jTqT/Ht/HAQ2i11
	 xQbzq7jUS6LyFPPX108QYxAECE3but2OnbOsF8LdbVcEoYB9xlb6X9AwLjRf4GqjYDUBE
	 Qiwv94rbehPwuN81XdIBkzZmQSlUlIZ+ydnWoP3xVCJ+THqUN6bVtTMSTnoA8iBUGxfuw
	 0SgQJGY+9+pp2EKfqyqJx5YsThpuWoglMsvF5z/aP3CwuAGKgr44GwCi+CoPiN92QEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354364;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=TJX/XIKCsi3daiBjv8ak3RxeTwcwG5PZFxjb3yglzr0=;
	b=I1FVvy5eNymZAU46bUZA27XOvw0WYQ61Mdheqx/T2vwgcZ2BYWLpoA2FCRZU8empkxI7
	 Yp1FmJbtDeDqSfV+Y/kSLF8cxenBGY4r5zRWZZM8NMym9tIa9fpx1TEE1EcRxmOV+D6mc
	 wur7qnzlCkO0i4nR2y/Qoy0twON4iFfoQqvq9k/aKrtAprboRGvLaZ34wmXIJFQbucjNC
	 d05pdJbS/4hhsgGqoNqodKOxwVgqB3lU4/9tR+tXHF8plpijZBFWCGGPC7LokAaFOuMbu
	 GaDhRB9jaPpUSc+Icn6H4jePWV3hLn2XXY/V/WmfAjggVWBUVHoPcyVcyrXjE2h4nqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZW25DyD+;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0679606A31D
	for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 17:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0679606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZW25DyD+
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id dVJoxrfLkVK9UdVyVxwel4; Tue, 15 Dec 2026 17:06:03 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dVySxssmZkya2dVySxaOaj; Tue, 15 Dec 2026 17:06:00 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b21737b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=P-IC7800AAAA:8 a=K9xxgefYot6iG7ZX4WIA:9 a=QEXdDO2ut3YA:10
 a=d3PnA9EDa4IxuAV0gXij:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=TJX/XIKCsi3daiBjv8ak3RxeTwcwG5PZFxjb3yglzr0=; b=ZW25DyD+mSCx
	yXi/LybcnMDfZKXIxiC0Wuv8OfRNzoc43W9WIsxx4W7bh+1q5YhfHEC8V1aYQAMdKodjxqHyy5yQw
	UMzDNZfgRa82kwkmz6NX3RZZ3VSHLWWZPmvOxg+In+G5F36d0O7gk2Uwvk3rP8/EHyKNfaJ+sZscz
	pcfDPy0ZoedOOhduZ8Brpp18bOJ+J7MDHgqOucaJ/MjONAz/9i8fO/qIco7kvWfSKl191XP27+4Zc
	3SMEIfueLRq0KNjKZDPaxSbNkizBXWZRYuciqlemZx8C4IGkoYpMtLD58k0XpisnIvv9OE1WQCR5G
	xPm6G3vuMw/yEHCKH5Cb8A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:55894)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdVyR-00000001AkU-2nor;
	Tue, 15 Dec 2026 22:35:59 +0530
Message-ID: <ae11c167-bc3f-485f-8ceb-dcf943b9b285@roeck-us.net>
Date: Tue, 15 Dec 2026 09:05:58 -0800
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
Subject: Re: [PATCH v6 5/6] watchdog: w83627hf_wdt: Remove manual watchdog
 refresh
To: sashiko-reviews@lists.linux.dev, Paul Louvel <paul.louvel@bootlin.com>
Cc: linux-watchdog@vger.kernel.org
References: <20261215-w83627hf_wdt-improvements-v6-0-5c8f4498d1aa@bootlin.com>
 <20261215-w83627hf_wdt-improvements-v6-5-5c8f4498d1aa@bootlin.com>
 <sashiko-outbox-271079@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-271079@kernel.org>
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
X-Exim-ID: 1xdVyR-00000001AkU-2nor
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:55894
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfAd59F3mk5CcJDj1Yoj9DWl0keFZQvscvjkSbc4zDDANzb75OqmEEYI9o3VYUWryM9kzvpCxSttwEBH3r9x73MO3bz9o9QpZsw2qd6JIzPAHgIOeTe+5
 QyZWWaLlxQL8xofK8rdxJz9GQa7WXkTvm6V0YvJkBpHVnFJvvUwKAykNR+/MDG04DyV1ubQr0wpUn0wJ5ZPE/tSGq6j0Px69HMq4VPYE+ac7419412qKvwkG

Paul,

On 12/15/26 08:36, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] watchdog: w83627hf_wdt: removing early_disable breaks ABI and
>    boot stop
> - [Medium] watchdog: w83627hf_init() clears minute mode without
>    refreshing timeout
> --
> 
> commit b2ab0ec9c88bfa71cbdd27f561b66c8749bbff64
> Author: Paul Louvel <paul.louvel@bootlin.com>
> 
> watchdog: w83627hf_wdt: Remove manual watchdog refresh
> 
> This commit removes the early_disable module parameter and the manual
> timeout refresh from w83627hf_init(), relying on WDOG_HW_RUNNING and the
> watchdog core keepalive ping instead.
> 
>> diff --git a/drivers/watchdog/w83627hf_wdt.c b/drivers/watchdog/w83627hf_wdt.c
>> index 58b2e14cd534d..5fc8d48e4fb35 100644
>> --- a/drivers/watchdog/w83627hf_wdt.c
>> +++ b/drivers/watchdog/w83627hf_wdt.c
>> @@ -59,10 +59,6 @@ MODULE_PARM_DESC(nowayout,
>>   		"Watchdog cannot be stopped once started (default="
>>   				__stringify(WATCHDOG_NOWAYOUT) ")");
>>   
>> -static int early_disable;
>> -module_param(early_disable, int, 0);
>> -MODULE_PARM_DESC(early_disable, "Disable watchdog at boot time (default=0)");
>> -
>>   /*
>>    *	Kernel methods.
>>    */
> 
> [Severity: High]
> Does removing early_disable break userspace ABI and boot-time watchdog
> stopping?
> 
> early_disable has been a module parameter since commit be281588d0bb
> ("watchdog: w83627hf_wdt: Add early_disable module parameter").  Dropping
> it makes modprobe fail with -ENOENT whenever /etc/modprobe.d passes
> early_disable, preventing the driver from loading.
> 
> Setting WDOG_HW_RUNNING also does not replace early_disable=1, which
> stopped a BIOS-enabled watchdog until userspace opened /dev/watchdog.
> With WDOG_HW_RUNNING set, watchdog_cdev_register() keeps the hardware
> armed and pins the module with __module_get().
> 
> If handle_boot_enabled is false or open_timeout expires in
> watchdog_worker_should_ping(), the machine will now reset where
> early_disable=1 previously kept the watchdog stopped.
> 

Sorry, I guess I wasn't clear enough with my suggestion.

The idea was to keep the module parameter but not use it and
instead display a warning if it is set (possibly only if
HANDLE_BOOT_ENABLED is disabled).

>> @@ -260,17 +256,8 @@ static int w83627hf_init(struct watchdog_device *wdog, enum chips chip)
>>   	}
>>   
>>   	t = superio_inb(data->sio->addr, data->reg->timeout);
>> -	if (t != 0) {
>> -		if (early_disable) {
>> -			pr_warn("Stopping previously enabled watchdog until userland kicks in\n");
>> -			superio_outb(data->sio->addr, data->reg->timeout, 0);
>> -		} else {
>> -			pr_info("Watchdog already running. Resetting timeout to %d sec\n",
>> -				wdog->timeout);
>> -			superio_outb(data->sio->addr, data->reg->timeout, wdog->timeout);
>> -			set_bit(WDOG_HW_RUNNING, &wdog->status);
>> -		}
>> -	}
>> +	if (t != 0)
>> +		set_bit(WDOG_HW_RUNNING, &wdog->status);
>>   
>>   	t = superio_inb(data->sio->addr, data->reg->control) &
>>   	    ~(WDT_CTRL_MINUTE_MODE | WDT_CTRL_RISING_EDGE_KBD_RESET);
> 
> [Severity: Medium]
> Can clearing WDT_CTRL_MINUTE_MODE without reloading data->reg->timeout
> cause a premature reset during boot?
> 
> If the BIOS armed the watchdog in minute mode with a small counter value,
> clearing WDT_CTRL_MINUTE_MODE without rewriting data->reg->timeout shrinks
> the remaining time by 60x.
> 
> watchdog_cdev_register() only arms the keepalive timer when
> handle_boot_enabled is true, and runs it asynchronously via hrtimer and
> kworker.  When handle_boot_enabled is false, wdt_start() never refreshes
> data->reg->timeout, leaving the 60x-shortened countdown active.
> 
> The later commit "watchdog: w83627hf_wdt: Add minute mode counting" in
> this series stops clearing WDT_CTRL_MINUTE_MODE in w83627hf_init(), but
> this commit breaks bisectability unless the timeout is still refreshed or
> WDT_CTRL_MINUTE_MODE is left untouched here.
> 

Hmm, yes, it is necessary to keep this here ? A previous timeout of one minute
would now be one second, which is really not desirable.

Thanks,
Guenter


