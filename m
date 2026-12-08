Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744557;
	b=IZ0VZylw2uozEnLHu6E1pri4K6DFm5G1QsufbkLGLFpVFkeUsdrGOuNigyB6D20mAhoT
	 L71RJAby+bJ9NRY2nu1WFx7fm2wqiPEK5qi/5IqFQ3kI3MVT/nJGxw+DCifHHRbEFsyiI
	 dKUfUjPayEi+JeWVAQHwUgqxrpnQoNLnEYP9kP2Yl5Qv4QCZaDsdqBymchMZPTrMI0v5s
	 Dk2Z3SVhHFhKcf70mMBC8TmV0q72qwTVF4sluKq3SEyAVk85bfMOvM6mNTtaQtZdtQSeu
	 WpIDHK7XjOCGZp5jnRNC1t+Yt5u8Ka3Wm/zepuhpHQdm3RLVpFY8lS4zVcSkZ9cuoxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744557;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=FGQ+Zu2sqD9C2RZhhNC+cJ3JrFbgamRkjCKQdWrB6oE=;
	b=ijTngEOBMXqDvER9ATpqRrNwn5pHiokbY2Uu41kAv3lc8ESUqvdCIg+uc3iXfwKJFcmr
	 hnINPeWDleMtYdQXDAv+WemiQcU0PZvBq4JeRrQv06RDk+c21eI+zWPPzJPfAF2654JFB
	 I0c+ZbhZBsdRfxCM15HRPkaBNaGh3mLbsaOb7QSudCj3CI3qT2qdA7SogGntip5VBfDk5
	 XcCBptLb5krD1qcuO0ldA48DmCesRuhEjnV20yNjBu5lMHqTap6YL5iKlUgoquRJdJLcz
	 SE59mIQrPwwtvILkSP4M7zO4/qKm/Euj2lXnatJnCIwtYZ6BXoHI/kIpKBgrjZyT2Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=LXSltwiT;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC89606A31D
	for <linux-watchdog@vger.kernel.org>; Tue,  8 Dec 2026 15:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=LXSltwiT
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id awfjxBLyYV16IaxKuxtbmr; Tue, 08 Dec 2026 15:42:36 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id axKtxpmRfxnYNaxKtxCsa7; Tue, 08 Dec 2026 15:42:35 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b18256b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=b_zwnIMIX-BX9lMkDBQA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:To:Subject:MIME-Version:Date:Message-ID:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=FGQ+Zu2sqD9C2RZhhNC+cJ3JrFbgamRkjCKQdWrB6oE=; b=LXSltwiTmXFM
	6/LsNiWaGW07jPrXOrKqjuxYLlww3tQX34KJcDUCTsHN8zOS6Lmdua6hxMrIaULixJqNkLu5nPX+N
	IAyrRpbuSu8uznPClga+xa04IieyZwI4EgQK5DeBEV787pqkUt+Yf7zAE23oVn0LwXmKmrbaiGtRK
	EvzTMzUiHyV3RemDdRQSJ3E/Tw/ESSr3OQJR9nembB75APcmSChrsVhnFxubvMTYZ8ugmBEzj70eB
	HPfdl0MhfhFa4iaQf72IqgPhHVXEVu9Do+YqyC3JZGq0nYR/KlIvw+Zzb62pf1c9Dda+pKlIAA3VP
	KcL0zQXZKWcio0XTXoCuRg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:51994)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xaxKs-0000000039o-3pqs;
	Tue, 08 Dec 2026 21:12:34 +0530
Message-ID: <d118f8df-119f-453c-b71e-143b7c75fa0e@roeck-us.net>
Date: Tue, 8 Dec 2026 07:42:33 -0800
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
Subject: Re: [PATCH v2 2/3] watchdog: dw_wdt: Guard shared IRQ handler during
 system suspend and resume
To: sashiko-reviews@lists.linux.dev, Lee Jones <lee@kernel.org>,
 linux-watchdog@vger.kernel.org
References: <20261208125014.4059679-1-lee@kernel.org>
 <20261208125014.4059679-3-lee@kernel.org> <sashiko-outbox-256570@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-256570@kernel.org>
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
X-Exim-ID: 1xaxKs-0000000039o-3pqs
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:51994
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 36
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGK/9QXkes12mY+Wd5aT8rACE8FCW0z0jBrknI+pEg2bLEvK8r6X34J7MJarBCXZJchDOv0ZDlwRVgiKfdqx4HMCH5MNwZZxBRR1E18feNP57tcMz52u
 0wLjzkvA6eNw3fdGtW6QBJsuVR8cldneC4dM9kTFe4AzINokZ3tRRIUu0joQ4Ox8Pg89WY+96f1qP52DK4KY07YWi/KmWDpcwUgIw6IkAUjyQAmfcr47jglA

On 12/8/26 05:06, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] watchdog: dw_wdt: missing I/O barriers around
>    dw_wdt->suspended
> --
> 
> commit a8cced468daa973ee72cdd7b9809dc38dd998a79
> Author: Lee Jones <lee@kernel.org>
> 
> watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume
> 
> This commit tracks suspended state in struct dw_wdt so the shared
> dw_wdt_irq() handler avoids accessing registers while the watchdog is in
> reset and unclocked during suspend and resume.
> 
>> diff --git a/drivers/watchdog/dw_wdt.c b/drivers/watchdog/dw_wdt.c
>> index b9a34857810b5..65829e4d48b3e 100644
>> --- a/drivers/watchdog/dw_wdt.c
>> +++ b/drivers/watchdog/dw_wdt.c
> 
> [ ... ]
> 
>> @@ -363,6 +365,10 @@ static irqreturn_t dw_wdt_irq(int irq, void *devid)
>>   	struct dw_wdt *dw_wdt = devid;
>>   	u32 val;
>>   
>> +	/* Pairs with smp_store_release() in dw_wdt_resume() and error path. */
>> +	if (smp_load_acquire(&dw_wdt->suspended))
>> +		return IRQ_NONE;
>> +
>>   	/*
>>   	 * We don't clear the IRQ status. It's supposed to be done by the
>>   	 * following ping operations.
> 
> [ ... ]
> 
>> @@ -416,6 +429,12 @@ static int dw_wdt_resume(struct device *dev)
>>   
>>   	dw_wdt_ping(&dw_wdt->wdd);
>>   
>> +	/* Flush posted MMIO writes before unmasking the shared IRQ handler. */
>> +	readl(dw_wdt->regs + WDOG_CONTROL_REG_OFFSET);
>> +
>> +	/* Pairs with smp_load_acquire() in dw_wdt_irq(). */
>> +	smp_store_release(&dw_wdt->suspended, false);
>> +
>>   	return 0;
>>   
>>   unprepare_pclk:
> 
> [Severity: Medium]
> Do smp_store_release() in dw_wdt_resume() and smp_load_acquire() in
> dw_wdt_irq() actually order the MMIO accesses against dw_wdt->suspended?
> 
> The smp_*() barriers only order normal memory, not device I/O space.  On
> RISC-V SMP (where snps,dw-wdt is used in k210.dtsi), readl() ends with
> fence i, ir, which does not order against subsequent memory writes, and
> smp_store_release() emits fence rw, w, which excludes I/O.
> 
> In dw_wdt_irq(), smp_load_acquire() emits fence r, rw and readl() has an
> empty __io_br(), so the status register read is not ordered after the load
> of dw_wdt->suspended either.
> 
> If a shared interrupt fires on another CPU during resume, dw_wdt_irq() can
> read a stale WDOG_INTERRUPT_STATUS_REG_OFFSET before dw_wdt_ping() takes
> effect and raise a spurious pretimeout notification, which panics the
> system under the panic pretimeout governor.
> 
> Using mb() after the readl() flush before clearing dw_wdt->suspended in
> dw_wdt_resume(), paired with rmb() or mb() before readl() in dw_wdt_irq()
> (or a spinlock so mmiowb applies), would order the MMIO accesses portably.
> 

Lee - that seems to make sense to me. WDYT ?

Thanks,
Guenter

