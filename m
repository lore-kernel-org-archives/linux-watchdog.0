Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346219;
	b=ZHZxtQDB5PupKSDuNK3GTzHQo6E083L7V5RFWL5YnPLNAOvaJX4sOVfzuN7+mpK9RyHx
	 eWiAbgs/rRDnLcOfOQtV3IJFpXyERSPSO46zdaTgYC2tRifsSdr4zep5a1FrTBq0257Qf
	 Ha9Q8XNivNSQ5+kqU5viVTLNN4TNOhObm32whEFIsNLIWzao8DgidXYqf+SWawJPTONEP
	 Gff9OXP6M6OSWNd/hYA/4s/PIJyyYC00L9zlnSr+7maqrN0O9O3R9aY1DsbHYQT4dqN5x
	 XvOBfoch/aO38bvFsRyUvPhDhpAA7HJt00pL30JaFrHTjcNBmI1rBqO83BQsf08ujQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346219;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=Uy2q7Fjky4nk+lIYwpXK4GWa7+sqaSWG/1CGiG0b76U=;
	b=EMyw6yOtHRFmEQp+aUOJ/wnRSrczQNNzMKsT/L/2GCz5fqYVZY579Ny60qCYTpG2rVLp
	 1I0Al32BPk5OEbbhGMAxqGbXaUv1GIrKvHKhgnNlASXLF3weot42uW6FMUsfSywFhVrnM
	 fUO2PJyOcPaW/+QJKeDRU4EMQJM/5a2hejJc8l0M5RH304OyhT0Bdkooy5DF/hYKb//gI
	 29hD4b6ZzjNz2++V6ugnNi5s6T1Ssu02EIWFyLzXf9s/87lWDkh8p8tCiKjRY9VZofoGk
	 iKG+C07smrxOBivnnBvN2a8IjmvQuccgjdWxcXEPQlpuQ5fk5UBkcWNJeql6S+BCd8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="ju7/bSOS";
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6920606A322
	for <linux-watchdog@vger.kernel.org>; Fri,  4 Dec 2026 01:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6920606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ju7/bSOS
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id ZEp8xooR6VK9UZHi0xT8Rm; Fri, 04 Dec 2026 01:03:32 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZHi0x0xgQYsqSZHi0xNNNe; Fri, 04 Dec 2026 01:03:32 +0000
X-Authority-Analysis: v=2.4 cv=PIAP+eqC c=1 sm=1 tr=0 ts=6b121164
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=0ZMSLWdgsYklJ4j1640A:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 a=GvGzcOZaWPEFPQC_NcjD:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Uy2q7Fjky4nk+lIYwpXK4GWa7+sqaSWG/1CGiG0b76U=; b=ju7/bSOSR+f0whicDbcXL4oSCL
	lS/FH1TMq63jMEY8YRQgouuf+cDUpyz0L/2VNtZbkRd3mVO5bZK3m+JLnp0OydLcZQzE7ydsirVk+
	YT+85cJcRxjx/zLlGPkaJEMhlOYK0hSnUZTLr857eoKOgRWdvP2uJgtPgtNITVkuni6cbiR2gPZUV
	Lkr7J+oj2y/h3qvmL3SUCHGxlXP327BaaodcxFIXse24h1JwgVGWzXoQyQurnWUEJW1DzLRsFYhvA
	xBeyd8e3nflrqF3fh5/mws/jqDJlmI+FINkKXbQYK0sTitZoEzlrgFIiadD0WLF1T61fBIdRgZFA5
	LbB84oxA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:49482 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xZHhz-000000037L1-3C4l;
	Fri, 04 Dec 2026 06:33:31 +0530
Date: Thu, 3 Dec 2026 17:03:30 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Lee Jones <lee@kernel.org>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Fu Wei <fu.wei@linaro.org>,
	Suravee Suthikulpanit <Suravee.Suthikulpanit@amd.com>,
	Al Stone <al.stone@linaro.org>, Timur Tabi <timur@codeaurora.org>,
	Aaron Plattner <aplattner@nvidia.com>,
	linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 4/6] watchdog: sbsa: Evaluate MediaTek WS0 workaround
 after IRQ fallback
Message-ID: <de96f1c9-26f9-425a-ba77-b5da3772f1a0@roeck-us.net>
References: <20261203173039.1142495-1-lee@kernel.org>
 <20261203173039.1142495-5-lee@kernel.org>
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
In-Reply-To: <20261203173039.1142495-5-lee@kernel.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZHhz-000000037L1-3C4l
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:49482
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 18
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfM+k7Q7lyfosUUSUlgQQI47jT1TMaYSjRr3KwHIpUVgFD3vjE6RrGpmpQt07K5KkHvmuUQZBgNcLrZpZUMoJkRrpDICuA8IDZ8JDQTvhdqsUYhZc3roI
 BicmiJjPUUbCSnN4thOypu9mYztAz9jjFaR8BhfkoafgSWK/MpOsuXuX0j4uYo/5TkOjyYvyQTZWkBex/Fbezrz1/Xrl6HSchGajXAEZbjGs4lNFELfITAFG

On Thu, Dec 03, 2026 at 05:30:07PM +0000, Lee Jones wrote:
> sbsa_gwdt_probe() calls sbsa_gwdt_get_version() and applies the
> MediaTek WS0 race workaround before attempting to request the WS0
> interrupt.  If platform_get_irq() or devm_request_irq() fails and the
> driver falls back to single-stage mode (action = 0), neither
> need_ws0_race_workaround nor wdd->min_timeout is updated, leaving
> MediaTek rev 0 hardware without the workaround.
> 
> Move sbsa_gwdt_get_version(), max_hw_heartbeat_ms initialisation, and the
> need_ws0_race_workaround check after the IRQ setup block.
> 
> Fixes: 48defdf6b083 ("watchdog: sbsa: Adjust keepalive timeout to avoid MediaTek WS0 race condition")
> Closes: https://sashiko.dev/#/bug/linux-01e7e345-bbe4-47e2-a2be-00d65eb15869
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied.

Thanks,
Guenter
