Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120640;
	b=DAdunOgbU4yI6f/mvwhhC2h/VOLC2vuR2obWd06JVDEs5OIW3dhQ7qu8dOyUD7bbYjAV
	 s7moz4HxZNh6d6yx3nXkakHbBQQv2Xhz2EsyRXpLb2yEKwTb0xEyJp9PFJGSQo0GntToB
	 aS0A0h6yjsnFjWOl7uyJs7LGw0NX/LiYqk8DM2Xtl6Eu7ID+jHFquyojxzqVNzMfRV3pf
	 +qyrqzWMVAU5w/KxEDuBlMiQI/ucCXC5Z3iCsrIKGkZXTjnWHsUc/rm8Up9ktq9QMjuf8
	 Ezwxz5AAVEpBFnPD+Y8AOjn8rOZBHeQAXaSUEtvUwqODY4DW42NQmmX0A8e6EldvChA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120640;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=RctEqU4sbnKIEAnTuvKumDobPixVENlDUYYQ0R75zoI=;
	b=YD5li/vQNhhkawSOmop/U9cAmJZ+IjhrJ3tiXUGEAmGASYB5M/ejLt8ZFEX84miMP4OM
	 noz089klMOSSSPwiTJRZZm5ZHFJvMFkN2i+OoSEuvLClIsrP/6SCdrGfEjn0Emn2xkxvm
	 ltUzjfBm6wjcs6LN+Tmld4jKeFF6rPDn8Z948JraFosJq1MAD8NetvDiDr48WT5nCKMen
	 zZQZ6QyMP/SIQWkdMiYAA4MO1h4hg0qu4ZzAMNscFDTOBqqkct3AhNB0b6JcvHKAEvcFW
	 5qPNgPswwaGq0tMWRaHCr9d6eidQASMfi0/cKDJs+vR3qlclbRur9KiqGYfU1MNpo5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ntDkXDlB;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDBE606A31A
	for <linux-watchdog@vger.kernel.org>; Sun, 13 Dec 2026 00:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CDBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ntDkXDlB
Received: from eig-obgw-5003b.ext.cloudfilter.net ([10.0.29.155])
	by cmsmtp with ESMTPS
	id cV8Pxt6BMX1kwcXAlxRfDl; Sun, 13 Dec 2026 00:10:39 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cXAkxx4TEhDA5cXAkxCLtb; Sun, 13 Dec 2026 00:10:38 +0000
X-Authority-Analysis: v=2.4 cv=DLaP4zNb c=1 sm=1 tr=0 ts=6b1de27e
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=YlVwaGLO9uMKW45ZsHgA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=RctEqU4sbnKIEAnTuvKumDobPixVENlDUYYQ0R75zoI=; b=ntDkXDlB0mEJ
	yNeF9OkcQ+xJzgXOYRufqdO4v1F7JIzJBJsufMZ2C8pdCAolEbb4sK2XzzmqoaZb+rDjjHFzY491Y
	tDjLc4gwf2v+a8vRbuvOhNh41Hon2R0/wTk9PnMGosfZttKEvNPE+7sDKurM+qfa/f9+9+55XVML5
	pGj8v7aVWxJuOVHyHmOiFzBBbXEx1uE9ui1+nEehoC8XnwCM7C3QhFudhh3IoH9rbRmKNM2Fsfp5c
	jwv/hp5V8EFrm6l3VN5/2HOVVOVUemphZRpR7Lqh7jGsA56oGWfQm4jWpjaTrRTHUWtiea4GgiFCf
	s9tAhdiSO/0pmqYFUc1C+A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:53322)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcXAk-00000004OIu-0H5H;
	Sun, 13 Dec 2026 05:40:38 +0530
Message-ID: <d22a2bad-8d4d-4e1b-9d00-afe54931cdf4@roeck-us.net>
Date: Sat, 12 Dec 2026 16:10:37 -0800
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
Subject: Re: [PATCH v6 2/6] watchdog: booke_wdt: report resets forced by the
 watchdog
To: sashiko-reviews@lists.linux.dev, Rosen Penev <rosenp@gmail.com>
Cc: linux-watchdog@vger.kernel.org
References: <20261212233710.415874-1-rosenp@gmail.com>
 <20261212233710.415874-3-rosenp@gmail.com> <sashiko-outbox-266124@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-266124@kernel.org>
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
X-Exim-ID: 1xcXAk-00000004OIu-0H5H
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:53322
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfD4kWMBGC4GEyN7VzSUVHACjBrZLH5WsGj4pxb3Ez0SuEHvJbs0/zWDNVHvGSga9M840kc9xU0Zo13J8gTrUyvtWEUdF2IolwE6SWdyWRwDjxRFSda9I
 rO+aE77dxzPFQ+l9aJ8N+YTXGHyDGNcB0PJAQwit3dCEYyPMgthSeNqNIQKzqEMXrczxJhb6YzMJQN+dqJg6UHUVm3iIZFE+6YN4L2YwpN/i8p57YjuTiC6P

On 12/12/26 15:44, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] watchdog: booke_wdt: booke_wdt_init() misses offline or onlining
>    CPUs
> --
> 
> commit 95c8a9fad048f86efb31cf57de5effc56507b9e8
> Author: Rosen Penev <rosenp@gmail.com>
> 
> watchdog: booke_wdt: report resets forced by the watchdog
> 
> This commit reads and clears TSR[WRS] across all CPUs during
> booke_wdt_init() on non-Book3E-64 systems so the driver can report
> watchdog-induced resets via WDIOF_CARDRESET.
> 
>> diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
>> index 993e811ff9d25..e9f049b2a883d 100644
>> --- a/drivers/watchdog/booke_wdt.c
>> +++ b/drivers/watchdog/booke_wdt.c
> 
> [ ... ]
> 
>> @@ -246,6 +261,20 @@ static int __init booke_wdt_init(void)
>>   
>>   	pr_info("powerpc book-e watchdog driver loaded\n");
>>   	booke_wdt_info.firmware_version = cur_cpu_spec->pvr_value;
>> +
>> +	/*
>> +	 * 64-bit Book3E clears TSR, and with it TSR[WRS], early during boot.
>> +	 * TSR is per CPU, so check all of them.
>> +	 */
>> +	if (!IS_ENABLED(CONFIG_PPC_BOOK3E_64)) {
>> +		bool reset = false;
>> +
>> +		booke_wdt_info.options |= WDIOF_CARDRESET;
>> +		on_each_cpu(__booke_wdt_clear_reset, &reset, 1);
>> +		if (reset)
>> +			booke_wdt_dev.bootstatus = WDIOF_CARDRESET;
>> +	}
> 
> [Severity: Low]
> Can on_each_cpu() here miss CPUs that are offline or coming online
> concurrently?
> 
> on_each_cpu() targets only currently online CPUs and does not serialize
> against CPU hotplug, so a secondary CPU offline at boot (for example with
> maxcpus=1) is skipped.  In arch/powerpc/kernel/time.c,
> start_cpu_decrementer() leaves TSR[WRS] untouched on secondary bringup.
> 
> If only that skipped CPU recorded the watchdog reset, bootstatus misses
> WDIOF_CARDRESET on this boot.  Because TSR[WRS] persists across normal
> reboots, leaving it uncleared can also report a stale WDIOF_CARDRESET
> after a later clean reboot once that CPU comes online.
> 
Nothing is perfect. Unless you have an idea how to resolve this, feel
free to ignore.

Thanks,
Guenter


