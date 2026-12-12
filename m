Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099724;
	b=TqMueKpdfZ3A5vefUYM7WUkyMi5VQ5xJ8rr+yoYCm3PkT5U89pWu/z6L9dWDa1i50p54
	 /GEpNvSP5Xb/RyD04Rcbd2PThBEme3tLqvdQehaqfA5X/kxoBfTnXXkAWlAuEUPWsr5XZ
	 xGPZKmcA5lovFRsoDsBjhx1ildgs0m0vSY4f2IQyy/77VWQOV3wY62EQOym5st3dR7kWZ
	 p+SFn1rgewWtzU/tE5uISNjdU54WWGzun5xp9ElvZIkcbewWqA1LkxRMDN2AY9Y4BZ4ZO
	 89drHVVeftOsrBwUHrDrrFA6aPMjGuRSHDEwOTXwg+rYiFpsuLLWOFTsf8f016AG6hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099724;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=3gcMhfDKQ+0nk+AXthjvAQzlMGTP3qLEPN9b90fiN54=;
	b=b8klEpWnQLoEBI1a1txSzd0R+z0i7FDYueNZxGAVXTxR7qV8Z3CcWNuu22hYRZALgcRJ
	 jcatPK/6j5MD2VmJLRJ243l+ATplWJp7EWRrmDy8xoX7mUeF1ExTTm7HlQ55DxBVh5Lwc
	 D6rhxAuZ7LGl7yIKRfeAd8vFXsWABpcDOK/QZwMrwJf6xI/BeDmq5EqL8rnuVKjbG4bLF
	 Oxl/d5BLKCkWbtm+8IqyTnt/Wdj7B+jPIYy8h5JN7pCklYPY7jKzUSlEYN7Ivv2YaqTqx
	 LATkYnP2xwQlTmjD6E4SKkNZlN4JdnJFH+aDTxgZHFicNXNZQ/Tmox0PlvFhuKtZxjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=B5UmeO+4;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6081606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 18:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6081606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=B5UmeO+4
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id cAWxxnCg9yb4YcRjPxVyrx; Sat, 12 Dec 2026 18:22:03 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cRjOxOfbx4QrncRjPxz275; Sat, 12 Dec 2026 18:22:03 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b1d90cb
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=CDz5QIcRl6CxGT6kJo0A:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=3gcMhfDKQ+0nk+AXthjvAQzlMGTP3qLEPN9b90fiN54=; b=B5UmeO+4riNIuOnON2ew9ba+zU
	FsnkyQebO22Hem4WyDJeUOnk4JeXTfEmMkpuFCIW9bCoa0k93tBw9T2BGrEMmQ6+f7JWDgabu2656
	4cBv0H552RZ0Qd6w/6VI4/qLGIoUNWJShNgvftEGbHWTRm72Z/UJXomZuer5ciIjQXx2TZWLbgnYZ
	toKR63FBwgZR86uDd3jMpbYd3Er+Ouvxb8W4plZn/kkK1n+YNdXluaLQt2iBrb9EPAcVgQJagGpBL
	M80vShNmlVeWWbeqJNG2IUyURWkE2IFjkOxek8apvF7xdJSZAT+I45LQw0Tz+c2P16pTa/RzQxWJW
	EvF6T3Dg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:54822 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcRjO-00000001hIB-1Xxf;
	Sat, 12 Dec 2026 23:52:02 +0530
Date: Sat, 12 Dec 2026 10:22:01 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Rosen Penev <rosenp@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Wim Van Sebroeck <wim@iguana.be>, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH v3 2/5] watchdog: orion: arm the pretimeout timer only
 when a pretimeout is set
Message-ID: <efa97fb5-ab89-49e8-88a0-8bd592ae28d9@roeck-us.net>
References: <20261211221604.263555-1-rosenp@gmail.com>
 <20261211221604.263555-3-rosenp@gmail.com>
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
In-Reply-To: <20261211221604.263555-3-rosenp@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcRjO-00000001hIB-1Xxf
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:54822
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 36
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfLT+dv0Tma3x15OCovW+/Fawh+vj/wpTNHXzdnwQXzcsyiAQGdQS9SxFPTjXtIaDnQuBBWjP0v9lA2oUZt+HJzIjiXyQPqCMPC5Dk0T8ZmxctmArPuqs
 1AGLKUpNCVTpLPRg9Uhx2EuVVKFMk2XQ7uWuVK3f41axI3VYRtKNOg+fHXXKixwTYff0eEscOqZXDzht0dlW2MK1NLLf3PvW1azdYhTwttxtBkfmTUx4gQbh

On Fri, Dec 11, 2026 at 02:16:01PM -0800, Rosen Penev wrote:
> On Armada XP and 38x, TIMER1 provides the pretimeout. The start and
> ping paths load and enable it whenever the pretimeout interrupt exists,
> including when no pretimeout is set. TIMER1 then gets the full timeout
> and expires together with the watchdog, so every watchdog reset comes
> with a pretimeout notification nobody asked for (with the panic
> governor, a panic racing the reset).
> 
> On a Linksys WRT3200ACM (Armada 385) with a 5 s timeout, no pretimeout
> and reset output disabled, letting the watchdog expire logged
> "watchdog0: pretimeout event" about 5 ms before the expiry interrupt.
> In one run the expiry interrupt was lost entirely: the pretimeout
> handler acknowledges TIMER1 with a read-modify-write of the
> write-0-to-clear status register, which also clears an expiry event
> raised in between.
> 
> Load and enable TIMER1 only while a pretimeout is set, and disable it
> otherwise, using one helper for the ping and both start paths. The start
> paths keep enabling TIMER1 in the same TIMER_CTRL write as the watchdog,
> so that TIMER1 never counts down while the watchdog is stopped. The
> shutdown callback stops the watchdog without the watchdog core's lock,
> so serialize the TIMER1 update in ping against stop with a driver lock,
> and only enable TIMER1 there while the watchdog is still enabled. A ping
> racing with shutdown then cannot restart TIMER1 after the stop.
> 
> Fixes: e07a4c79ca75 ("watchdog: orion_wdt: use timer1 as a pretimeout")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Applied.

Thanks,
Guenter
