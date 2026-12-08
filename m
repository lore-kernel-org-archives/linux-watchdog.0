Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744796;
	b=WMm+ik61tGMLwROSCSN828Y9vMMEExIi7ZWSKfnwxWSHuTcNwvUeZb8mkNCiIIsaX84c
	 EcF890uUggazdsfQ0WxRkUEfrfYWlgt/7klZqWKSHLDNt7zBFg7R9M8xKTeL8sAA3XZXc
	 seA8Vhoxef0x3gBAQnhTq7X8Ta1rtg8fowMLS1amcdKgvm2dOmJhWUVRvYNSqq9t7J/io
	 gPIJjoDm55v15jPtzEuteQB8m68a9mth1qHZ5mibvxZmgK0SeXylZdhd0bxK6AfoNsq2z
	 f+juncr2nFNGMyVkPoW7oE2CAe7ugyjC6s7le806cWpwwF8R54ZO7vqVCxFDOgeSHfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744796;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=TAUGxe4S+9vOCO3VWbjPi5I9C9B3wfQVWC4ctXQyzVU=;
	b=oS1U728x3gUWwQy+0b6xVYUEoCEY1NUJ6vNfH2gSHd8bc1FvrybuzPKm3RajY1kAavt+
	 M+aefmqhab2m2dctl+GUYP6nCKxS8MJpcQ8ul/3huGWVfwCM22egiIQKj2oLQA9gFBT7H
	 rL8cXMwv95rxWsv6JdqUP0r9b6rkD8Ky1j4ruI7m9L2pGcA2I+RkG7TBNN7Pp46GX8Ge+
	 PT6nfoiZ8NNVPqZSmo/FEcrn8ZjDjG+4+OV1lR5fmWLWrHKMOTQNYYzRsh2ZqTAkUA34J
	 Hy5FPpkP43Z/JLvXHujSd05uvZK6mRr0aDpL4/wkEJ5T8LHvZkp0fUHtVKtUilP7FzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vxpg9aMt;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC72606A689
	for <linux-watchdog@vger.kernel.org>; Tue,  8 Dec 2026 15:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAC72606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vxpg9aMt
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id ab1jxKHACX1kwaxOlxpW5n; Tue, 08 Dec 2026 15:46:35 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id axOkxe3Gn4QrnaxOlxiePx; Tue, 08 Dec 2026 15:46:35 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b18265b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=sfOm8-O8AAAA:8
 a=VwQbUJbxAAAA:8 a=pYUB3rPNxVkG2UVf4jEA:9 a=CjuIK1q_8ugA:10
 a=TvTJqdcANYtsRzA46cdi:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=TAUGxe4S+9vOCO3VWbjPi5I9C9B3wfQVWC4ctXQyzVU=; b=vxpg9aMtSYXoNz/zIFXX/qFpEF
	PRbGCgApk1hcPkaWQi++1CJPPagsw3YNaWLtMFhP0HjfzkgewARR2ITv1LpFWDhLFt95S8ikXM9qH
	oL7YvVyCCQQzXD3jh+jOy4GTND2lFlF/Veps/N2QXGz0p4+QjLaOGbirKKbc9FOtXEeyUSHEHli9d
	ajL5F4Ufwzg4q/FczimTCJF1bday52mM1p372W6Mu/NxQn7s84Ou/gEoQXWcAvgmDvJv10/8HSGO1
	m5FhxxHvQljnuJcfg2Fo1EfF+xZLYDVaVgiYJarIaQwXaG6a/UHAYHSzhebP9m6aX2gTqrGS9vVYz
	bkiKWL7Q==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:38690 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xaxOh-000000005BQ-11Vq;
	Tue, 08 Dec 2026 21:16:31 +0530
Date: Tue, 8 Dec 2026 07:46:30 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-serial@vger.kernel.org,
	linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 3/8] dt-bindings: watchdog: mediatek,mtk-wdt: add mt6768
Message-ID: <e7b251bc-dd3f-4902-9026-04192e7e10ee@roeck-us.net>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-3-abc364a2447e@protonmail.com>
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
In-Reply-To: <20261126-6768-init-v1-3-abc364a2447e@protonmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xaxOh-000000005BQ-11Vq
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:38690
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 67
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFLL1pCe5TI4FlwDQYGNjR1eosnGPcbFENpCZvZkWVD0l1SePmMFIwFZ/FqKc2KH26rRPO1pGwgr63hSWXCff/MDsjvaV7O4jKBCjVVZA/P8RqHlWZG9
 FaZMk7Y8dGvGtubr9M0dfeKGISoBATxG+Q8OD/qDegzUBnsfGGMG65ns8STzOZiffhEfu0DhNTOBmbScXQqRtG6CkJGa8nz8UrcMqdOehqrnyGs01Mtmi5yq

On Thu, Nov 26, 2026 at 02:39:56PM +0200, Roman Vivchar wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add a compatible string for the MT6768 watchdog and a binding header
> with its reset IDs.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> Acked-by: Rob Herring (Arm) <robh@kernel.org>

Applied.

Thanks,
Guenter
