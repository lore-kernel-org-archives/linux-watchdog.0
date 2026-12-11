Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998379;
	b=olIWn6pvnAW7x2ir0TAh/DxB2rY5vG8BIyqfK4jzMk83WqNpjHSjQUS18Ma5bLIyRA30
	 R8PmRz7iw/t4SfmWDC1kpGmskj9tHGjF+kVGV3Bz5JPX8BOg6x2rD1PCM61Dc/KaEcM5q
	 r8JnWwu3Z9e5BXK615OFiDCtlO7miPpdhkrvDzqjHr239/Sa8p6T454EsEAf3GkOhFImW
	 5NwmiYbP6q+Pc3dp/qT0TOrbWDj8mXHGIpFb62y0XLuDqHrSM1b2ryv4NpbcKR3Z7XlHk
	 3ZJ3+VKymP+hGycsJ5xnX48fEbgzl3MHrdhikMC+dgM9hBUwV7e2ohFb2Awd7G/W5fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998379;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=pf/RVeOy6vJKonkZzaKP76+vNTF796R2VB/KzzRpiB8=;
	b=CjXr6em9250jSeUEP4Pqpm3v1weRQK5woNqFU6knBEbE/1r+dRYY5wh8mzz0WQvAFjl/
	 8YGgBiOX4cYcIaYDw8TQGkwS0jdOSv1qCtTFVVIMB7mZbJTh/xHOVNL7/0GY7J8M0pZmy
	 Rcb6QGfh/xoVuj/7RRJnH+dyI9bYk+1r5PrY1ZSjxCmLot6OhqGd6na7OUXyHPt24AtcJ
	 51v+3wyZlz+WNSD05OgWj9F8XWK8HFpKkSi9DcpUEW5HOzGcRSxQriWOdrQAuURJN3arK
	 f4EXno5oKYrIjQR9obPzj4pM6xpGmH+ALkS5BETgFG+zm5ISIQEopf8np78scWcbIRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="AwPax6T/";
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F16606A31A
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 14:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F16606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=AwPax6T/
Received: from eig-obgw-5003b.ext.cloudfilter.net ([10.0.29.155])
	by cmsmtp with ESMTPS
	id bmBJxqNRZAR1ic1Mox5beI; Fri, 11 Dec 2026 14:12:58 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c1Mnx21iIhDA5c1MoxXU6Q; Fri, 11 Dec 2026 14:12:58 +0000
X-Authority-Analysis: v=2.4 cv=DLaP4zNb c=1 sm=1 tr=0 ts=6b1c04ea
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=EgahoUkMAAAA:8
 a=CS_KMxyOk4FwdYC9nhwA:9 a=CjuIK1q_8ugA:10 a=D2SkTF70-_n5gOfERQdM:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=pf/RVeOy6vJKonkZzaKP76+vNTF796R2VB/KzzRpiB8=; b=AwPax6T/gJlOu4FmIgOy1go+gU
	P1vqf5CLQExL8fbsd1LckiGrOweJtN7PvWmuBwxVPjBdN1P0+QPZ7SyqqrV0pJAXt65DHI5qFOAYT
	hB2swyVpoT5tSc1UtsW8g6gClWNPF85DdxNHWMJ52FDeRemtPSa3p6bhabIJXB6jGa/Tb7F9EEJPV
	5cR3/HhP9H3M9V7+WvRlkS3SRVPB2eozFv0Qu0+W7G30YvaKVPX5uxiZqCKnfD92IdIctC3aEENQt
	pQmbbJwdqMyMmmO3I3k0bv931QK77TM02/tLFJN47i+D0AosBJ0WuhWpuEhUFvAezlCQD7AwvLn4s
	oIynGHAQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:34592 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc1Mn-00000001MZh-2PC1;
	Fri, 11 Dec 2026 19:42:57 +0530
Date: Fri, 11 Dec 2026 06:12:56 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Guanglei Zhu <zhugl3@xiaopeng.com>
Cc: wim@linux-watchdog.org, guozh23@xiaopeng.com,
	linux-watchdog@vger.kernel.org, joel@jms.id.au,
	andrew@codeconstruct.com.au, linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>
Subject: Re: [PATCH] watchdog: aspeed: bound the pretimeout before scaling it
Message-ID: <7da22365-e1d5-4efb-bc63-7a71f4472eed@roeck-us.net>
References: <20261211101656.1859897-1-zhugl3@xiaopeng.com>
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
In-Reply-To: <20261211101656.1859897-1-zhugl3@xiaopeng.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc1Mn-00000001MZh-2PC1
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:34592
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 24
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMkDJtoCKu2xlMLzEoh6PlOoAc7JRPKKIiVuLKcx/PW0mvb68iVGq8hEkjrgoBK4OIahq/Nvkad6myc8Ky2oWNcabxq9KxMi5BdU0VNcf8cS0K91hq6Z
 yYvYLWH6wlqHgHdlSmJZMmkJGDCu6oedfL+MxKFRPyxbNw7dW6ou/XhRI6ZrHyVx8hWwcHhxiNlGnVNI7QFT64h46KTNeHgSLV84P8jihlXEsHSGgMDXiXtR

On Fri, Dec 11, 2026 at 06:16:56PM +0800, Guanglei Zhu wrote:
> From: Liu Chao <liuc63@xiaopeng.com>
> 
> The driver stores the pretimeout of the watchdog in a 32 bit register
> field as a number of 1MHz ticks:
> 
>     u32 actual = pretimeout * WDT_RATE_1MHZ;
> 
> The pretimeout comes from user space, and the core only checks that it
> stays below the timeout of the watchdog. The timeout itself may be as
> large as UINT_MAX / 1000 seconds, because the driver advertises
> max_hw_heartbeat_ms. Multiplying such a value by 1000000 overflows the 32
> bit type, and the truncated value is programmed into the hardware.
> 
> Bound the pretimeout by the maximum that can be scaled without
> overflowing, the same way aspeed_wdt_set_timeout() bounds the timeout.
> 
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

Applied.

Thanks,
Guenter
