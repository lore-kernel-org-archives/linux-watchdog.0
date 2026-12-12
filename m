Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098480;
	b=B+0c1hh8qodNL/0sMzHP56WhfzBGd5T//P4TK8ea3sWhbzxh9KNyd2l9J600H9j1jq61
	 Ug4f4ZEde3/AOzMElXo9sHDzD8ijRdY3LaqR9E7l18hL2wCARqDYqXb7YLsLGXly2vJ4K
	 YACAlRAWZM2OULxfdq6VgWdbldHVq4gi+9a5Fyfk1wUwRwM7VSMiV97dz5z01LaoIVYWY
	 nPwl9j8q0x5Jfr9hy6iDZeCJFCJc4F0yho6qlrwn4F7w3XeUPVaj2hYinM/T5S8AigQD7
	 AKkowtTQU4eBRWvcaaqra8b29l8K/fu/OTwL9ozU82D+ro1Oa1+teSp80IHhP22ciiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098480;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=cb6WGeRp+B+oYem+v24URa34xOE+MTtkeBN7m6LB1l4=;
	b=4VpdfU6xEoYmHhkTejAp6WH211BjHNKBBKc+fubzwuerXjBbPaL+lNAiDlNLhkXKPpdd
	 6CbqA2JHPjhebXH1JJIqGvNSxzlnrSFq1gzKSAHb4YijnWQ4Ktz8Cr3utiAnLBa3q4cWl
	 fmu4umyer0aKvZtaBnmzHqmBviRpJOJw4T0od3fo4iawbUv3Y6CyIQ53KoJ1Mv2l/swkF
	 5xtXhh//31EOVztuivaiZpalnqWSUURZWBAcLJ5XOUHtwE20xGWnHrl2wTZ7tqS7N+0OC
	 y0u8FznxNUibHBxYD4gX71KTg4ohH/D8Jo2SdfWdd5S5UE9Wk6L60Hckx/7z1mpHZ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=cZRPLe3Q;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4AF606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 18:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=cZRPLe3Q
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id cP3uxdy1y4vCDcRPKxq6Bb; Sat, 12 Dec 2026 18:01:18 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cRPKxaZkBl0cZcRPKxGVFH; Sat, 12 Dec 2026 18:01:18 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b1d8bee
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=l9Y6BHF0xhH_C1psE4IA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=cb6WGeRp+B+oYem+v24URa34xOE+MTtkeBN7m6LB1l4=; b=cZRPLe3Q1loc
	NTtFOqAyMf+bOOEs5Nd1QCxj0mnk296qJup/Or0uWebm2OFXFgpolO7XgIbLv+ILI6kgghp8H+/BQ
	OmHXXb09Mx5eUWHETYNVXmvyjqMFrvzTCtFLaoGdGnLDS7kBhuYGinTWGqasB2aHu+JlYRUrZ8LkG
	tiyTsXZUL7lAbT0VhWNJ14AN/+BYAhBwLgUsFSK7SYDnpGKs0WlbA+lpI4pLuQk+ykmxn/FWNJN4+
	TScnH2o3n2HxmWxJfWrrGC7VtgW0rEsSngGckn5PrjAt+Bt4WF+8McU/ZaVe0LzteCPbglwHrLZbZ
	HkgFwszBpgx+bMJlURQMKw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:45064)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcRPK-00000001YSG-0LI1;
	Sat, 12 Dec 2026 23:31:18 +0530
Message-ID: <5e7bb7c8-3bd1-4691-a756-af7b60df9d2a@roeck-us.net>
Date: Sat, 12 Dec 2026 10:01:17 -0800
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
X-Exim-ID: 1xcRPK-00000001YSG-0LI1
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:45064
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOW27td/+V44NYRNZwrAbffb5b/fAwPmZSLcgbBdjZdtFTGEzFt8iG/P4dQFB1LUQmtlYTNxhzrUFIKC0fBZi9y0+Nr/nDbCs1D7WxFeSXTriOAnoZMR
 DVTltTNA7K76VYNzQb9YjbZKV3wgYQlN/7QtFfCFYIsUNyFsXn4ZTvEeNYEbK+1C9zx0xEzh3v1DJm/O4pKDrVf4I47gzSBk7Rn5KEf9kggD471V+go0yFsK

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

If max_hw_heartbeat_ms is set, limiting the range here becomes
meaningless. The default timeout could be anything from 1 to
UINT_MAX / 1000 and is no longer bound by hardware capabilities.

Guenter

