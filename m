Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097733;
	b=xbTuBPZNk8RE8Hynw3VWoI5GDljVretbyzbJY70cLvHLuM4+rXGM7FokVsMgo9PSwMr5
	 L2h/wGeuQo49vEEfqa4Zq5ZdiBhQg0PnnUAfcXX2X58MQXeX9H9z1M6+lfso2ndo5+nzj
	 DohA3MkBx2t1MbSGNGdbIcOa9bv4fJBe6mCgMO8KkWoVPkWtCMVoOeZnyf4uQwHxpAoYm
	 8SvBIta1pqmnROfR5Wv1vp9pxZ/g/3wHM4tpr8DYhiKXpHsqrogAQqv90TI6N7POwTPm7
	 KDOkKov19jsvyYZ+1klcOeqlPlUrz0EKqjF9lhPlAiuaVOPxi6RYI2ViWw37oaU9DBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097733;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=BJPVFgGWWFS4WP399CjBXFmzD/LgC820bnpEFThLsQc=;
	b=IdWKmzEZ1bgMjLfxs8Wa/5w0Exm0HyJ1Tgi19q1wIQH9bo6I3nxVUujtspq2RZf83xS9
	 /fr3EY0ktf3Kw7c+i7ykFa9WPs2Yr/Vad91BWHBXhCIVyT1sVYKq/CvGqWfh65VtvKDC4
	 noGGbsqb1etNskbPz9vQBY9P+U2K1hRfWHDai/+TsqIjS2MjOS5p+GYagyXRUIOb1zndt
	 XDLdRmn4uMlvRnTobZBMY9XVy9Hw8VFamn8iKxFd6Pi3RGlGm+tWlCPDO+arHGKI8nWBB
	 zPjXbs68pyTb3fpjbjd5d1lRQmvTRhivTNR/+F+bJP6DyMCNslBI/JpSSWQtPZg6ogA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=rojwgTMC;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12B4606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 17:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C12B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=rojwgTMC
Received: from eig-obgw-6003b.ext.cloudfilter.net ([10.0.30.175])
	by cmsmtp with ESMTPS
	id cKvfxoYgIyb4YcRDIxVqam; Sat, 12 Dec 2026 17:48:52 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cRDHx32unXduOcRDIxm7SO; Sat, 12 Dec 2026 17:48:52 +0000
X-Authority-Analysis: v=2.4 cv=Xe2JzJ55 c=1 sm=1 tr=0 ts=6b1d8904
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=MGSYXzhFkbazAEe50lgA:9 a=QEXdDO2ut3YA:10 a=U7qgy1VyRASX9K7mvLUx:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=BJPVFgGWWFS4WP399CjBXFmzD/LgC820bnpEFThLsQc=; b=rojwgTMCsjc5
	AEne9RF5OWECzU+OPNceAZ0WpagrTuK3ABShFfXAg/GmC9z2ctUq6aqU7QPFN88wXk/E5te46pkWb
	3Vq3grGEEBiInI20fQQ2LCAzmEhPx0CXVpQyO1KQ3sJWCz1Z0wyQFniXdww3gR6ZcuDy3c4J0sd99
	E6ETtSnsmbOOpSksK56Bth3O0yA3Kiv5zPsIq/JQ7S53koadZZoJb8QFg3ZvKGJBeraS+0rLlEHCw
	1rQfgROVug8LNENP65N/uQN4AFpGyUmhPATz049VoFVXsi5pDFy32QF+IpbwFlGjMQHpVmc58Xl9N
	TaUWOzMSAl3j99Al5QBqsA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:50318)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcRDH-00000001Sdl-2Ino;
	Sat, 12 Dec 2026 23:18:51 +0530
Message-ID: <4e8be65c-be34-462d-aadd-1b223049cdcc@roeck-us.net>
Date: Sat, 12 Dec 2026 09:48:50 -0800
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
X-Exim-ID: 1xcRDH-00000001Sdl-2Ino
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:50318
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 49
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGSMXEqRRGRzcHcfOQpnKsfoIZ46lX51oLZp0BOCWIowFzOUixkiRdfVdhBMs9MLkrtgAvVIS2NWUOQIPsu3m3AVWulWr0RYyLahBa3H+0cNZT+ArfSV
 WXPtIlsdHi1uzssSSyY9/bbBdY2f8764JEkzpakE2PQbsh49WbBpnb3TGJfp5LwgLN20vATscCPumy8xXMHoj7A0vVfnuP54KVsWK12/Xegz2PPf0emFDDJQ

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
...

> +	booke_wdt_dev.max_timeout = MAX_WDT_TIMEOUT;
> +	booke_wdt_dev.max_hw_heartbeat_ms = MAX_HW_HEARTBEAT_MS;

This is wrong. Either set max_timeout or max_hw_heartbeat_ms, but not
both. If max_hw_heartbeat_ms is set, the driver does not have a
logical max_timeout; in that case, the driver is expected to set
the hardware timeout to max_hw_heartbeat_ms if the requested
timeout is larger than max_hw_heartbeat_ms, but it must accept all
requested values for wdt_dev->timeout.

 From Documentation/watchdog/watchdog-kernel-api.rst:

* max_timeout: the watchdog timer's maximum timeout value (in seconds),
   as seen from userspace. If set, the maximum configurable value for
   'timeout'. Not used if max_hw_heartbeat_ms is non-zero.

>   	booke_wdt_set_timeout(&booke_wdt_dev,
> -			      period_to_sec(booke_wdt_period));
> +			      max(period_to_sec(booke_wdt_period), 1ULL));

With (and if) max_hw_heartbeat_ms is set, this is now wrong.
The default virtual timeout, in this case, would be a constant,
typically 30 or 60 seconds. booke_wdt_set_timeout() and/or
__booke_wdt_set() would then be expected to set the hardware
timeout either to the requested timeout if it is <=
max_hw_heartbeat_ms, or to max_hw_heartbeat_ms if it is larger.

Thanks,
Guenter

>   	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
> -	booke_wdt_dev.max_timeout = MAX_WDT_TIMEOUT;
>   	if (booke_wdt_enabled)
>   		booke_wdt_start(&booke_wdt_dev);
>   

