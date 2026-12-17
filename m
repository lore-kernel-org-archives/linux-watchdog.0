Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527593;
	b=4z8cp6rwPy6t36SxZLIMBeYfn6iXETD1FeMutSkkqQ6M7hsK4UVgrseEpCt26EhnyPAP
	 bF+HWbrwj2LcBT1ZoqTGk2qp0+gK0IKm7MSL+Ak44uITQ4I3FJVPbi2+RHXksqnoN6OvY
	 +6IMxSziFdX9Q35NAyfWocU5Dr29OzoEuY6BRa7Ge8Y8Mj+6ref9AOHMHyymK4VYKVvAv
	 ARBadJQFhKX4Zbnv9TRuoiDJZ6jo3vvo4c3ck0h199raeJ1E3au2LseqBkLGIZsi6ucje
	 zK1gg57ah5Umb/NObJYqH3qzm0mIKz5y3c2fC7vTB6rUX6lQy4z3X/ryxr0sDcUNpcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527593;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=AsMZl7Z8EwGn6p701HvUQFM3V9S6RQX1eRaixY73RPk=;
	b=cj/gh6D7wPG4Cy8cuJZufm+/a6fYwAM9tJtMfLIvN5HVBfUB1aUux5VUmwLOq9KR+kMz
	 AUHevmiYwvI3ohXiwfgN97/+QeWQHusWC8iVjrcdSTztLIV6H43wmaRNPFswZmc+ElseG
	 +G7aK7WTV6VbI+tW4CWQrKVu0WteWjKHl0dkcy6PWdF/WD41hkkIV6HGjmTI5avTYlCMw
	 lji1/GOKa9ZIuxdPibUbGIsapn7t8mhTReLuwzLOehElGQd4C66bubgyDvUJNTLhpeZKv
	 PMMBOBFMzHXKa7d0hKrUtdk+s0UGUsHkuovo+F5aawQ5RP2Jj9Em00xhQ5IXJO1f93w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=wl0lE+XK;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21E5606A33C
	for <linux-watchdog@vger.kernel.org>; Thu, 17 Dec 2026 17:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E21E5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=wl0lE+XK
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id dzqkxERILX1kweF2Wx4QWp; Thu, 17 Dec 2026 17:13:12 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eF2SxCr6VDPUgeF2TxZwUD; Thu, 17 Dec 2026 17:13:09 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b241828
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=LDBv8-xUAAAA:8
 a=_jlGtV7tAAAA:8 a=ShBTuuorD6rrYWrDawwA:9 a=CjuIK1q_8ugA:10
 a=DZeXCJrVpAJBw65Qk4Ds:22 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=AsMZl7Z8EwGn6p701HvUQFM3V9S6RQX1eRaixY73RPk=; b=wl0lE+XKr9ALB7/lnH5daIzFIg
	PoYdFUg9eOydXUzlZKfwiKCQxxECp876wBuE5grNg4UGLSFWWvPKeWywoT57bC6i6Degu19JnRwiP
	NwkCZzoJsSzXgsLsE2QI3uPE2ifId6s9K6iHVhzl/8yVCFDKMd0bFZ5V6xmKV65dpRqUL8x9j4E3+
	5h5idG73XOGhT0DBo5frI+rjG+anPsn85pxfGgh2eCTUQy432lqaeJ9igtxOQmA/NM/9f4q+VOqtc
	hPp1IiUqt7/G/1np/xZuA1HktVIYCUWbkM4xVaFLtmSBaah+rm1SjRh+fz5XxBNVULGyC738aAdyj
	ZUVQLyng==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:40596 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeF2S-00000002qSV-20XS;
	Thu, 17 Dec 2026 22:43:08 +0530
Date: Thu, 17 Dec 2026 09:13:07 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: linux-renesas-soc@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH v2 2/2] watchdog: renesas_wwdt: add support for R-Car
 Gen5 SoCs
Message-ID: <93112bf7-3bfa-46ad-aaa8-ff37344912bf@roeck-us.net>
References: <20261217114329.21153-4-wsa+renesas@sang-engineering.com>
 <20261217114329.21153-6-wsa+renesas@sang-engineering.com>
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
In-Reply-To: <20261217114329.21153-6-wsa+renesas@sang-engineering.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xeF2S-00000002qSV-20XS
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:40596
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 23
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGQlYCh8AERffzX22YZEr15pqqWCFjt78tzcpsviyxkSaq8SLFZ0wgNZGkhrh02ZllicdtjcH0O6qZm2lZrFyzxHr+knVciB4aPgySnP425VGT+7m8pe
 AXSx6UJSpEjcuiNdQlO+nhOxEWYM25Ems4aTxiX+IuwWSpixZil6QPa7Lh7hTRWBqU6UEZio+n4j2J3mBzxjDjwYCs0Qs0Y2YPRPj7rEuQqibjGlZVyILb8j

On Thu, Dec 17, 2026 at 12:43:31PM +0100, Wolfram Sang wrote:
> These SoC utilize only one interrupt. Adapt the driver for that.
> 
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

For my reference:

Reviewed-by: Guenter Roeck <linux@roeck-us.net>

I'll apply the patch after the upcoming commit window closes.

Thanks,
Guenter
