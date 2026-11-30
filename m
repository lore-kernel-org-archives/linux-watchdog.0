Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051807;
	b=cdK+sNObm+RRgMuclxllaXu5kyKaTnsLZg6DVJmICDnc1/+YWKmo5IxnBSSCtzX8F3d7
	 ZASt31Ahj2c/ITnISRFQV2fTAtuIG1vr9oYDOirBN/z/gHsyEmtiYQDd7AS+SOO9bp3SS
	 kvUEBchigBUY9+goWvbRI5V4uGE/y5HAzdcobXUjvsNAiMesvNJq6+6P4htPvNLodXUHs
	 Cc1Pvg2O+gQGq3m9JE6Pjb/D79mrRICLUOhQ2izz+3KapcjbUn3KBcr1k8FEqeu3muN/+
	 Ix2qC9un+7gGVyLIhFkkfhN5+ov0uucgiQ5ydtuVOnJB/sC5kezp3Lkgx7kdjseJfRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051807;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=TfQc2uDH+cpa7pjUqps6f0xDOwhZ0+LxzkuktyValuo=;
	b=ock6TVa7IGqXICH0rV3JAu8UfhxBp1Vv4qlwVKsJ/XSsMvvFV09Y0jg4QlSP5RcEa9Di
	 7TNc93G9Vdy0x/CRf99ZvNDiBXhj4NrMxzMdjO7n44ck2TuRF+WRW2Xo78CPNm6y2dBSy
	 PyYGVUTaYHeSRWzIhj1Rrk43nULWdKRCX0OZls7v8C3ezNrFm0aNGQEO9LfjXwhb/rawP
	 TDfiNA9eMDIPFIv2AGmy3JJYuW1RW2YTzwVtUuC/4YEAB5bcXR0jIhaTSofE/TZAE7DfG
	 rzU8/HCG7cTQzmecMfewzbYs3ombnHMEU7dMzPNLe0kY7U5LKHEixggw638++jlBGxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=gvYPLq1G;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FE7606A320
	for <linux-watchdog@vger.kernel.org>; Mon, 30 Nov 2026 15:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89FE7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=gvYPLq1G
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id Y014xPklaRiNxY37RxInDy; Mon, 30 Nov 2026 15:16:41 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id Y375xFJ5idRrRY375xLqIX; Mon, 30 Nov 2026 15:16:20 +0000
X-Authority-Analysis: v=2.4 cv=LOhmQIW9 c=1 sm=1 tr=0 ts=6b0d9358
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=M0FbrtG7MMAA:10 a=Byx-y9mGAAAA:8
 a=Yhi1oHZ5zbdxLsb3pL0A:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=TfQc2uDH+cpa7pjUqps6f0xDOwhZ0+LxzkuktyValuo=; b=gvYPLq1GwOlMILK+sYvNJwfI+g
	LrCjCEDWrvL0gLc/MPkP37Ejg8W8PxJbKwE/RBF7aSBcfjWN4wSMqxULPwx/83JC//z15uiPCn77B
	LshUYGUNBmqlDnq+OUxsXRoSiHkH9VF/zoZCc/i1EiZe9T28wZABJwkaN5U2IJCtse1jvM31J0mVI
	ozpmTHmq71yp5k9uK9W66X3XX62/9iN1s1T8ak5wHdUPlXgATusAfYiHnyJq9O6/6di/A2pcQRiQ2
	3sjIj6SzHqfUud2G8ZnaiiAGry3Ryxk3ncoXKLajvuAAyFulO3Q9yb3+7GVurmWd3VPrYW4fswWPj
	72h5yhGA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60122 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xY375-000000026cv-1C1X;
	Mon, 30 Nov 2026 20:46:19 +0530
Date: Mon, 30 Nov 2026 07:16:18 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Pengpeng Hou <hppiscas@163.com>
Cc: wim@linux-watchdog.org, cl634@andestech.com,
	linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] watchdog: atcwdt200: select REGMAP_MMIO
Message-ID: <daed29af-01e4-4b82-9bc3-2f9b2b918c89@roeck-us.net>
References: <20261130130243.78456-1-hppiscas@163.com>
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
In-Reply-To: <20261130130243.78456-1-hppiscas@163.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xY375-000000026cv-1C1X
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:60122
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDUpUp74if0cNFDhkuaOoBiLGQ7ge1kiFRqokgsqu6yr250hs9/G1+gyhpTOP0sOYzVpuHVTuFlpz9wZwiEFzYak7SnZpRe7pFmKKqSbq0haO55gS+Sr
 yTYc5mzk/RmQqZMFZ5X1dw/+MWPUDwdhgfPz3fE97qjF4FZaXo3x8Z75r6UIPAllTMPlKGyp8D10Wvxo2GwckkyHujKGWYpYzEwbWRfaQiotxi5CBS0SeeJi

On Mon, Nov 30, 2026 at 09:02:43PM +0800, Pengpeng Hou wrote:
> atcwdt200_wdt.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but ATCWDT200_WATCHDOG does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: e4e0848ad046 ("watchdog: atcwdt200: Add driver for Andes ATCWDT200")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Applied.

Thanks,
Guenter
