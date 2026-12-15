Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354793;
	b=zRTTyJLqmnmfpHggE7IYoGbN1zkfxGMZwaBJV9zWohTsgv6NTaOmV1qOva9wygrvctzf
	 DTuTkuUk34MfGzekSgpdjvHFG5Tn9L66Gp2CmjmkYuUjfTs8kvdVqckCNOAiUCeG40jYF
	 jgvSeguPeQqK0RofHNKv4fJlZRMKH9aCRU4jXpOVGsGz9Hc4XwGDTaIaHYzUYs/quFUSw
	 Z9S//2qcLch7o1DDyjo+7j7i3HGjUtvxPuc4wpaAQE0rT7sklrS6zx0TWGmqcwCi+8fDZ
	 QCG56Hiit5u2RzIieDFpE4QPkVOCiabCKbdr/G6RI32tYLZspusiJdK7cOsdZ798l+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354793;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:
	 References:Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=fMiZ7Gr0wgXa9kAq080X4JDQygY2SfJQmThNVRciNps=;
	b=2xRANpm0VO1oGjTxTREHON06cOIc4zfoBz251w8BKXqFTXsVTZDYLkkoRxgVFAWWkNxs
	 dijYgr/km/LoxfxEYqHNCOPEojg8XjNK1wMNxTKGviw8yg0Xe54Z77DhPgpG+WbMwa9DC
	 S73/QG4P1THVRw5hX4eXJ2WzawnJ8qVpump006a3OSWo2DJx4eAIhWyw6ydEneIqp3pwL
	 HqqSUrKG4XtzbWe3+Q7BygEJbcE5Y6cihBqPfVUNY43t3IREyVEcPo1NmW53BEjjzVyTj
	 K2T084C3oKYCRFbU78zGXGXOpsDda8RRyNvGPakd0cNWeaeHLj3IVzpbLZh8iV3bBEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=DDYF+Q7W;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D54606A31D
	for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 17:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8D54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=DDYF+Q7W
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id dQGJxNhN9OOJndW5Px5g4r; Tue, 15 Dec 2026 17:13:11 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dW5OxjvV7dTimdW5OxJLf4; Tue, 15 Dec 2026 17:13:11 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b217527
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=P-IC7800AAAA:8 a=2j8RyKrM-my2R47OHogA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=d3PnA9EDa4IxuAV0gXij:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=fMiZ7Gr0wgXa9kAq080X4JDQygY2SfJQmThNVRciNps=; b=DDYF+Q7Wg+ve
	kdaqQl8EHRZn46KEsPIciAsZFC+5vJLeCtZ0I88Lflvftb8qyV7tSsFiSEsgof7FP2PvqEANYvmpK
	DUW87GFDIKyDgHvBcX2gJg/GCh0VYb1fzurkD7+AbZ+7Qa5bzVfmExU5RQU8bpfJqkHjIhqwHNxx/
	Xaawl9JGS6ikmuWSFXRqWJwsSfvTW9r48ZGbBXCzg31eYVlDtPN1GWpsDHjo4VozvWJVqhIlqHNqX
	IX99GR2Fs+J655XdauU75wvCeFfF1dA3iPLTubG3594EkA9ApZ1k1zn/FRCm09GiLe3/wvQ0Hij6K
	vYS35mp9nWV8W2vtxqfnMw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:37918)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdW5N-00000001Dh4-2jKG;
	Tue, 15 Dec 2026 22:43:09 +0530
Message-ID: <9a3d6c83-171a-40b8-ab2d-a4631941f766@roeck-us.net>
Date: Tue, 15 Dec 2026 09:13:07 -0800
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
From: Guenter Roeck <linux@roeck-us.net>
To: sashiko-reviews@lists.linux.dev, Paul Louvel <paul.louvel@bootlin.com>
Cc: linux-watchdog@vger.kernel.org
References: <20261215-w83627hf_wdt-improvements-v6-0-5c8f4498d1aa@bootlin.com>
 <20261215-w83627hf_wdt-improvements-v6-5-5c8f4498d1aa@bootlin.com>
 <sashiko-outbox-271079@kernel.org>
 <ae11c167-bc3f-485f-8ceb-dcf943b9b285@roeck-us.net>
Content-Language: en-US
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <ae11c167-bc3f-485f-8ceb-dcf943b9b285@roeck-us.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdW5N-00000001Dh4-2jKG
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:37918
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 13
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfNttvZrJPc5AcanhjmLMuw4D61dlACu9wUNpRsB0tc8RmTOVkZDbV5TCUYNKsuEeaWTa84Dd6T31kux65J1p1P7+W3mhk/dyi0qOemupSKGlzKdOihII
 bxnQOtT+QQN+/KLn7O+F2O9Z66zx34M/GKlpm4mnyG1tia+lJDfjSm3TBX1sVu4rqFUxR4FNGNsVqusOM2rpoLai5EEeIR1+OPg7jS/fiz8b9PBC/x5tYtOP

On 12/15/26 09:05, Guenter Roeck wrote:
> Paul,
> 
> On 12/15/26 08:36, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 2 potential
>> issues to consider:
>> - [High] watchdog: w83627hf_wdt: removing early_disable breaks ABI and
>>    boot stop
>> - [Medium] watchdog: w83627hf_init() clears minute mode without
>>    refreshing timeout
>> -- 
>>
>> commit b2ab0ec9c88bfa71cbdd27f561b66c8749bbff64
>> Author: Paul Louvel <paul.louvel@bootlin.com>
>>
>> watchdog: w83627hf_wdt: Remove manual watchdog refresh
>>
>> This commit removes the early_disable module parameter and the manual
>> timeout refresh from w83627hf_init(), relying on WDOG_HW_RUNNING and the
>> watchdog core keepalive ping instead.
>>
>>> diff --git a/drivers/watchdog/w83627hf_wdt.c b/drivers/watchdog/w83627hf_wdt.c
>>> index 58b2e14cd534d..5fc8d48e4fb35 100644
>>> --- a/drivers/watchdog/w83627hf_wdt.c
>>> +++ b/drivers/watchdog/w83627hf_wdt.c
>>> @@ -59,10 +59,6 @@ MODULE_PARM_DESC(nowayout,
>>>           "Watchdog cannot be stopped once started (default="
>>>                   __stringify(WATCHDOG_NOWAYOUT) ")");
>>> -static int early_disable;
>>> -module_param(early_disable, int, 0);
>>> -MODULE_PARM_DESC(early_disable, "Disable watchdog at boot time (default=0)");
>>> -
>>>   /*
>>>    *    Kernel methods.
>>>    */
>>
>> [Severity: High]
>> Does removing early_disable break userspace ABI and boot-time watchdog
>> stopping?
>>
>> early_disable has been a module parameter since commit be281588d0bb
>> ("watchdog: w83627hf_wdt: Add early_disable module parameter").  Dropping
>> it makes modprobe fail with -ENOENT whenever /etc/modprobe.d passes
>> early_disable, preventing the driver from loading.
>>
>> Setting WDOG_HW_RUNNING also does not replace early_disable=1, which
>> stopped a BIOS-enabled watchdog until userspace opened /dev/watchdog.
>> With WDOG_HW_RUNNING set, watchdog_cdev_register() keeps the hardware
>> armed and pins the module with __module_get().
>>
>> If handle_boot_enabled is false or open_timeout expires in
>> watchdog_worker_should_ping(), the machine will now reset where
>> early_disable=1 previously kept the watchdog stopped.
>>
> 
> Sorry, I guess I wasn't clear enough with my suggestion.
> 
> The idea was to keep the module parameter but not use it and
> instead display a warning if it is set (possibly only if
> HANDLE_BOOT_ENABLED is disabled).
> 

Maybe just something like

	if (early_disable && !IS_ENABLED(CONFIG_WATCHDOG_HANDLE_BOOT_ENABLED)) {
		pr_warn("The early_disable module parameter is obsolete and no longer supported.\n");
		pr_warn("Please enable CONFIG_WATCHDOG_HANDLE_BOOT_ENABLED in your configuration.\n");
	}

in the init function.

