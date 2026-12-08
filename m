Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744669;
	b=0DSdC8Nx/PEi9KKZrcrxTogevhaEE32IdjvttLaAzi/pCLsK5c8LslyeWYcyGBX8qxsJ
	 D9/9tqwP/XqHzjqBKgvqsjqFjLcVn8m5LcG/uer2XqayHLTKMgQjaTuxgTrd6XHHL5F0O
	 GOsn6oBxAkRlPi50YwqcD4p/PfC4lGymkRQoYfjtEk0D8aTlYWD13SZstYhajd2nu8Io2
	 8okjbwEvUHrfACsKRtipogMXYFF3V+sq798YFAgNhkS7dYd2cUa8/vfsfva+KKf6mlTJn
	 aXZTwlKr00pTZotQcAQ2I0S0FRgAAvon2CNChe4R8xM2+E7oM9ERiyySBAR6zfNTHqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744669;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=fWIo26ImMPDm+quwG8uT1QKqWyeYfnqJBr+O5P7idKE=;
	b=Gr/UeRLRsdQvYZlaBfOf02trq/C/PCOEr0VUl4hxyq3aSV3719R/ex6tOPpV5TvLy/fi
	 hge1hEZFujb6lDDl/DQk9UePHDPeMWyyczQn7XQP74jIP5yCQQKVCxm1Pbu9ye0z/dxx0
	 07+hPsnuabU9DI95N9rkOgPLiQyydzFCvhRIJSRYuQK2hE5dSmaLpVu9ir2B9j8bnitat
	 LHXv7FO7Ffi0PdBL5tH1+r9579zAzBUguW9vGEd1Rr9llcbAB++P5ZaXvC1pQLXaOs3uM
	 dg+f2+843ARgUhyre47i0XhYIiq8Xagnp9WkWblbNBeQa2zaaOEXj18XeBUs4cMJhfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZyIdaTKr;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C73606A680
	for <linux-watchdog@vger.kernel.org>; Tue,  8 Dec 2026 15:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7C73606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZyIdaTKr
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id anJ9xAEHX4vCDaxMhxF33x; Tue, 08 Dec 2026 15:44:27 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id axMgxF6kfI1BWaxMhxGqcT; Tue, 08 Dec 2026 15:44:27 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b1825db
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pcl_BSsBmK9Co3tdVogA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=fWIo26ImMPDm+quwG8uT1QKqWyeYfnqJBr+O5P7idKE=; b=ZyIdaTKrFieYMjsgIrCuTRUBJm
	XWLHI1FYhdpD8k3UvCD/2nIhBCOgp0M2Rii6uNXF5QOXt8jog6bBpFko3yhCjEipbUDwp1PeFPmoO
	RO4B2ce9pONzNF6NUDR7hjf2GLytuAmfa7lSVKUG/o3Gl2y6Kf6SJRLmyLKrj53TV2NxW0yQEHr10
	k9kybGeD9SYLfBqmT1FE6SvplidJgn0vevWCk9xGpWJH25r8EpAwTDH68lFe8G1dMGzN1BEK6VbEx
	yrusgsAp9cglLvX7MpcXJBqz7JqKtGFKx2gYd6AZNTH+tZ+bzALE4eQOjskq9cIx6jMK6Hvq253Wy
	Jam6E34g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:33122 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xaxMg-000000004Kw-1tK6;
	Tue, 08 Dec 2026 21:14:26 +0530
Date: Tue, 8 Dec 2026 07:44:25 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-watchdog@vger.kernel.org, Maxime Ripard <mripard@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>
Subject: Re: [PATCH] dt-bindings: watchdog: sunxi: add Allwinner A733
 compatible string
Message-ID: <11fe4660-d453-45af-8530-45c0b3b09189@roeck-us.net>
References: <20261129162118.4157045-1-tien.nguyenminh@embeddedlinux.blog>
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
In-Reply-To: <20261129162118.4157045-1-tien.nguyenminh@embeddedlinux.blog>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xaxMg-000000004Kw-1tK6
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:33122
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 53
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFpeRyrunUSyK7ex3oK7UwcyPyQR7+m8uR0UEsLnnVMDbnQvdQ12sEIQ7Vl41ZeCU0p1EhHFoZ6X+OcY2/b+fMMGTRB2fUSxDFPkf5/4QpyeHBKh/CyD
 5xHbzcg0NrxSOamIklJVpy3DGcgl5BRfAkLEMCAUZP2V1vfsv4XYPBDANGJIb3h+86PXUhauZe4qRXA1OarjxCMWHSbCk5NPqukvAxN2Goxy/bk739v7dmvK

On Sun, Nov 29, 2026 at 11:21:18PM +0700, Nguyen Minh Tien wrote:
> The Allwinner A733 SoC has a watchdog compatible with the one in the
> A523: the control, configuration and mode registers sit at the same
> offsets, with the same key fields and timeout encoding, and the same
> choice between a clock derived from the high-frequency oscillator and
> the 32 kHz one.
> 
> Add the A733 compatible string, with the A523 one as a fallback. The
> A523 entry is already in the list of IPs with two clock inputs, which
> the A733 watchdog has as well.
> 
> Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
> Acked-by: Rob Herring (Arm) <robh@kernel.org>

Applied.

Thanks,
Guenter
