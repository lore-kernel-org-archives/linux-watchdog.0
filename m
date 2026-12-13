Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128103;
	b=zXto9lV0ho8/fyseThNdmD7xz3/jCQrLfXP27knUht111M3I9enHfoD8tNUUezpASvzy
	 zshWh3lSSn7p2J+L+Liq88Bk4tVHRMKA04P8E3FbkajiFFNzr0/GGbFFxJXb6prK8BQn7
	 tB//F6wxhLFlevVCIH8K9nCAiC+eVc3vYz6+9nvTHn0jPUgtDia7jPu+iOA/+andnd4G3
	 99bau9Z4NcBN37uM86A1lq9/C6ixrnfHCo21QGzuXbrP8AFb7x9Z5anaE1y2u7u8/fX/S
	 +CaNPgkyyaRFIsJmy68eOES7RXsdc40cPMyqlqNih+5WC84SnS+1Ws3FXyDE3feouaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128103;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=hOpO8VGvuPlTDcEcF3XFiXoY/Wg0StZYye3NMT2H1s0=;
	b=3IxIEal2sv+ctcbVBF69VXNfTLqyjNxUGRwLfpc1+7LLoZxwLZl9SsT/QdM4Ic1pVeM1
	 Z1npTSLog8X/1MfVpdTRsHex2f99wDNKhRYZp3zcoKMZOi7bPyujWHv8Zp+0/iPaPrHTi
	 KefSKtQcYG5inv0dhOzSW4ABQWyW3i/v/d/kSx9a6uLJU1Vk6OiZs6Q3cyG4uivDqUo27
	 ZbJVnnRNImVHeKvonSfWwKoxUjjT+StmxFwHGdxfAWRY0JDvN2+jT+xHFPTNqtUcSm4M2
	 g1SC7Y5yyxqQTWJWQgR3R71weD/feN13CXWnWf5Y2hrLgIKk4sQJvnWHIj+1WcmZI9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=CPLCXAhe;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831DB606A31A
	for <linux-watchdog@vger.kernel.org>; Sun, 13 Dec 2026 02:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 831DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=CPLCXAhe
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id cRsIxpd0Fyb4YcZ79xXKJq; Sun, 13 Dec 2026 02:15:03 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cZ78xQLG9dTimcZ78x8ZE2; Sun, 13 Dec 2026 02:15:02 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b1dffa6
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=igjeuGPUyNto0z6tdTkA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=hOpO8VGvuPlTDcEcF3XFiXoY/Wg0StZYye3NMT2H1s0=; b=CPLCXAheD20VWAG+aCZlyN6axF
	w4TBEqCRUb3juW561KmzcukYd4pOuIXBk28sgswM8qK8tJyLO6ZFu3BhKBCMeUNwh/8i9EHbsqdX0
	2mNmIKZZLK3BeG9BiRf/i6nXq8+a+fuVGesvR4hjFLFrHNCNiIRLVoJ35hsFtKozNgV4tCRpwH60s
	3Xk8gwZodk8CG36W0P+MG5zWQU9Ug+2Q/gwvGu/IuTCYeBUappRO0dxfZlYWXmziEN2+Go3TVj7fj
	I1Lp+jiYHlk5xBHxVuzgR2wRTYWCRtpEZw/PaoQj+F3XRuzAAMh/ysovUBEBd0aqcNLSBTGvDDsgy
	lj8pKmog==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:41578 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcZ77-00000001396-44xL;
	Sun, 13 Dec 2026 07:45:02 +0530
Date: Sat, 12 Dec 2026 18:15:01 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Rosen Penev <rosenp@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH v6 3/6] watchdog: booke_wdt: convert the timeout with the
 time base frequency
Message-ID: <3ee6d17b-dd45-4a38-9371-9e437c43a5f9@roeck-us.net>
References: <20261212233710.415874-1-rosenp@gmail.com>
 <20261212233710.415874-4-rosenp@gmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212233710.415874-4-rosenp@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcZ77-00000001396-44xL
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:41578
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 20
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJWxgN/cGlnKBOw55EoO7I+/9UqLheQ9qRAt3EN7Jk7gmXkGme/l8CnDX55eTLir0QEKjD/lcrwIJ7/A88AR9aT3ZvwLNt6ikOFHmLXNz+a71Mpx+hiR
 h+QfTNuE8A4aYvaqFDAzRw5lv5UG2LpB3yjqcWSgg6VkEObRM2FJtCopjzCazrH6rYaL3zCwyPaU6shqdalE6kukELezY8BErrg1cXXl7Q0yQm3B147gEQIG

On Sat, Dec 12, 2026 at 03:37:07PM -0800, Rosen Penev wrote:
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
> On e500 the timeout is 2.5 periods, but the reset comes two to three
> periods after the last ping, so it can come before the timeout, and the
> watchdog exception comes one to two periods after the last ping. A
> watchdog daemon pinging every half timeout, 1.25 periods, can thus raise
> the exception, which clears TCR[WIE], so a real hang is no longer
> reported. The driver also stores period_to_sec(1), which is far beyond
> 32 bits, in the unsigned int max_timeout.
> 
> Convert between seconds and periods with the time base frequency on
> both, using one period as the hardware timeout: a ping within it, from
> the watchdog core or from userspace, always comes before the exception,
> and the board resets two to three hardware timeouts after the last ping.
> Set max_hw_heartbeat_ms to the longest hardware timeout, limited to the
> unsigned int milliseconds the watchdog core works in, instead of
> max_timeout, so the core handles longer timeouts. The hardware timeout
> is the shortest one of at least the requested timeout, or the longest
> one for longer timeouts, and set_timeout() reports it as the achieved
> timeout when it is the hardware timeout. At an 800 MHz time base on
> 4xx, timeouts of one to 10 seconds use period 3 and report 10, and
> longer timeouts are handled by the core, which pings every 5.4 seconds.
> 
> As the timeout is no longer bound by the hardware periods, make
> CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT a timeout in seconds, 30 by default,
> instead of a period number, and add the usual timeout module parameter.
> No defconfig sets it, and an existing .config keeps its period number,
> which is then read as seconds: 3 on 4xx, 38 on e500, both usable
> timeouts. booke_wdt_period still sets the timeout, as the length of that
> period rounded up to the one second minimum timeout, for existing
> command lines, but only when timeout is not given. An out-of-range
> period is ignored, as it now overflows the conversion. Update the
> Kconfig help and the comment describing the parameters accordingly.
> 
> The 47x cores use the 4xx code, but I could not find their TCR[WP]
> definition, so the 47x periods are unverified.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Applied.

Thanks,
Guenter
