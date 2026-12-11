Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999372;
	b=5qnVxy1lPC5lpHey0dXETg+n8XAS7vFqK3kgX2hwsMOUibQ2mXZ1Qdg9opHKiMuzcLgp
	 3ObHeY/ByBqm11u0chRIKvJ0opcR5UScE+QcP+qUlvv/YpVsfpuKPdMaEcyZwpIOc0s5+
	 j9j6tk6e/BoeiSbdmkO77DBXTDlMCJbDf+9cvXTYmhl86aaWZrib/Ns3j2xp3wjvnLcYP
	 I4aqDVwpW03eVrjB/ZVXyOrcnsOLtVBj7I+HF0kfddLV2S0PkoylpGmR1ryqaXS6Ox7x+
	 fxvPs2PHl8SXeuaibMgKgOpwcvE6aiQaJX/eiFERmIMoKg6re8ejjY2kLN3QDV7lCOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999372;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=S+XND3YZHqKftSXmg3HvbcitDU5P6WJY//m/3ZAQ63s=;
	b=jJ8Rkx2vv35oHacRoEKqVMq21P9Jyh5ESWJg6kqDv1OQOrtbukCVA640Nm+6ZyNXoLpo
	 gmI3c1XbTYxDESuRu8GrnYnQJejxfjqyc+X1xtJTOsIbP/QNXroKmCFV2PoRtQe3ZzsXs
	 NYEgKZKExwJWYjRcnYFjJl1jBf146Ibv6biupZDykJb8u2u7cQwwwWj9LR2ZmoT5W7LfL
	 nRyLW6dH+nFxaGhRyEPcoXsa0x4uRjCT8l4yTKmSMNrTuba4gxB2jaLnjNegFGOJvZDjo
	 zaQJG+ReV+GmL/21dXUfqX+pSN91rAoQkHyFDXpkuxb+wb/RR49edj7USaTAkbS92DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=BnjfQBjr;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CBE606A682
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 14:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63CBE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=BnjfQBjr
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id bzS4xWUqRV16Ic1coxMbOQ; Fri, 11 Dec 2026 14:29:30 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c1cnxyPapDPUgc1coxb7CN; Fri, 11 Dec 2026 14:29:30 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b1c08ca
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=r6nhraTUAAAA:8 a=45gLeAIpaPBdbwqo_soA:9 a=QEXdDO2ut3YA:10
 a=ZMFbNatx3uZnRPQ_hJUM:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=S+XND3YZHqKftSXmg3HvbcitDU5P6WJY//m/3ZAQ63s=; b=BnjfQBjr6u/v
	C3lVgWzyndWo7A9RRnqnhZmVwAiokHzmJ9L2Jn/zS8Rn1rEMJIfvjlcvlOHVEDeJCv40dD7sppJ43
	ghMH9gIp9xrkBuNYUqPmYIZG03a0sCx0VTwxzgjT1gfqdYbDfUsRXWy4H842STf67c2+I1iVgB2kc
	pTa5+uX7lCuh1bgLrwVSwKPXRIzucSaFbyVAtpSA+sV4ThimvSH6FNAwnSSYmHFSVSk1pvRNEf0mZ
	EESgsEK3aFVauXFILioKCIsevRvCQUo0a6YMb0MV0X/MWKg7f5OS5MnC/XnGc4GXU/06lD06vn5b7
	IZFpu/YoK6kEcijXQrlM6g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:57748)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc1cn-00000001Yih-3CXF;
	Fri, 11 Dec 2026 19:59:29 +0530
Message-ID: <d66c9e8e-361e-4c72-968f-7508ccd10f24@roeck-us.net>
Date: Fri, 11 Dec 2026 06:29:29 -0800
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
Subject: Re: [PATCH v2 2/5] watchdog: orion: arm the pretimeout timer only
 when a pretimeout is set
To: sashiko-reviews@lists.linux.dev, Rosen Penev <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
References: <20261211073929.976110-1-rosenp@gmail.com>
 <20261211073929.976110-3-rosenp@gmail.com> <sashiko-outbox-262825@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-262825@kernel.org>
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
X-Exim-ID: 1xc1cn-00000001Yih-3CXF
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:57748
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 52
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBw3+zzYz5OpYqZWN9iVz+6rAmPBXMdd08UsqyO6+pk3TciumISqw1JkBtYv+1Ygxu8e2GjXmguOgUS5kymiHB+mh2+9hiO3ZW/Dkwv6xdtYMwoTmOR4
 Rzjn9i49j2iKIQcglaHHKlRi1caxrod6eVd+6in0dpK3qZ3FtznmieRVRaZ8wr0Ply6C+B+ka0oMHpTKJZvh2StzJq3NncM3ye1p+1ogYPxHTCjX2j0vM1Qm

Hi,

On 12/10/26 23:56, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] watchdog: orion: orion_wdt_ping() can re-enable TIMER1 after
>    shutdown stop
> --
> 
> commit 16f66d8f29f864787bb13f4a12f597b8f1fded81
> Author: Rosen Penev <rosenp@gmail.com>
> 
> watchdog: orion: arm the pretimeout timer only when a pretimeout is set
> 
> This commit changes the Orion watchdog driver to load and enable TIMER1
> only when a pretimeout is configured, disabling it otherwise via a shared
> helper in the ping and start paths.
> 
>> diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
>> index 5125218b2d15d..74d5266096bab 100644
>> --- a/drivers/watchdog/orion_wdt.c
>> +++ b/drivers/watchdog/orion_wdt.c
>> @@ -181,15 +181,33 @@ static int armadaxp_wdt_clock_init(struct platform_device *pdev,
>>   	return 0;
>>   }
>>   
>> +/*
>> + * TIMER1 provides the pretimeout. Only run it while a pretimeout is set,
>> + * otherwise it expires together with the watchdog and reports a
>> + * pretimeout that was never asked for. Load its counter if needed and
>> + * return the TIMER1_ENABLE_BIT value for TIMER_CTRL.
>> + */
>> +static u32 orion_wdt_load_pretimeout(struct watchdog_device *wdt_dev)
>> +{
>> +	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
>> +
>> +	if (!wdt_dev->pretimeout)
>> +		return 0;
>> +
>> +	writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
>> +	       dev->reg + TIMER1_VAL_OFF);
>> +	return TIMER1_ENABLE_BIT;
>> +}
>> +
>>   static int orion_wdt_ping(struct watchdog_device *wdt_dev)
>>   {
>>   	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
>>   	/* Reload watchdog duration */
>>   	writel(dev->clk_rate * wdt_dev->timeout,
>>   	       dev->reg + dev->data->wdt_counter_offset);
>> -	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
>> -		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
>> -		       dev->reg + TIMER1_VAL_OFF);
>> +	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
>> +		atomic_io_modify(dev->reg + TIMER_CTRL, TIMER1_ENABLE_BIT,
>> +				 orion_wdt_load_pretimeout(wdt_dev));
>>   
>>   	return 0;
>>   }
> 
> [Severity: Medium]
> Can orion_wdt_ping() re-enable TIMER1 after the watchdog has already been
> stopped during shutdown?
> 
> During shutdown or reboot, device_shutdown() calls orion_wdt_shutdown() ->
> orion_wdt_stop() while userspace tasks and interrupts are still active,
> without holding wd_data->lock or clearing WDOG_HW_RUNNING.  A userspace
> process with /dev/watchdog open can still call watchdog_ping():
> 
> CPU0                            CPU1
> device_shutdown()
>    orion_wdt_shutdown()
>      orion_wdt_stop()
>        clear wdt & TIMER1 bits
>                                  watchdog_write()
>                                    watchdog_ping()
>                                      orion_wdt_ping()
>                                        set TIMER1_ENABLE_BIT
>                                          <-- watchdog is stopped
> 
> Previously orion_wdt_ping() only reloaded the counter registers, so TIMER1
> stayed disabled once stopped.  With this change, a configured pretimeout
> causes orion_wdt_ping() to set TIMER1_ENABLE_BIT in TIMER_CTRL while the
> watchdog itself remains stopped.
> 
> If (timeout - pretimeout) elapses before interrupts are disabled later in
> shutdown, orion_wdt_pre_irq() fires and triggers panic() under the panic
> pretimeout governor during a clean shutdown or reboot.
> 
> Serializing TIMER_CTRL updates between orion_wdt_ping() and
> orion_wdt_stop() and only setting TIMER1_ENABLE_BIT while the watchdog
> enable bit is still set would avoid re-arming TIMER1 after stop.
> 

That looks like a real problem. Please fix.

Thanks,
Guenter

