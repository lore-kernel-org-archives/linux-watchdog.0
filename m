Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998270;
	b=dLnD9bTmshHRiBtX/nJZ0Q1mBu22lSRYSmCuo+6qMAcIlBuNn/I7Cw3Sgyq2sxnk5oPS
	 2kvrof1A/m1mSRViYo+MelYflKG56UTXUmVt7QAS6dDhAYIYtLQimp+rV5Hrgm+SF2aoT
	 sqMm/ST+nBhLZrXVSDlL4o+hIv1yEJda7AudzCF+XKrw91jfFHszkF5W18+98ke+/bnkM
	 zSkyl8bsWNLc1CwJjwmYD6BD7dKPDm4/Mcb3+NqbCP8yHGH5OFwTmPLFxuwINZTXGmVi5
	 /U8yuMG7j760j3/Tpa4KqXMp9WENSAuf8JtYroE6b9/cug0GBdf7TdwJVqzs12s3oCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998270;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=nJPK/xyWi0eVb7xnvUKBcTX/KIyDGTrSlSCRzx5WHVs=;
	b=3SHlKnpZ3VVaJt1f4PQXl4egmvFelI8GWOoDBp8K7zXlQJDhh+AVs0dWh05NkiBS32uw
	 feBbcHu+M5ckCUmEJ6hEIVbs/lByHIxmuXCpVjwKMTPLf9QVwrKAbYugamJvdZA9dRSMA
	 aH/Xis+4902ljlpEBivE3W9eNIK2FFw41PyED1frZBj0hcEBkZqaJCa0w55flYddkT12H
	 PQahC7CMhV9a188EW5k7+OIzfHrJGKi5uZCTGF9LLmocdnJtARUzHn+/Toy1ZW0lI1tDD
	 ORJu6ioK6aemGJt4eISrXWpdzRDn4MEKLYdCrUVIASkjT3phsSEe43gbH2AggclItUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=RdtpLIzz;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF49D606A31D
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 14:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF49D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=RdtpLIzz
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id c1FgxtL5gAR1ic1L3x5afU; Fri, 11 Dec 2026 14:11:09 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c1L1xyXdUYsqSc1L1xe1VI; Fri, 11 Dec 2026 14:11:07 +0000
X-Authority-Analysis: v=2.4 cv=PIAP+eqC c=1 sm=1 tr=0 ts=6b1c047d
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=0Y1Ws8CkgO-oB3N5obcA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=nJPK/xyWi0eVb7xnvUKBcTX/KIyDGTrSlSCRzx5WHVs=; b=RdtpLIzzyAbqyULfxFoaiscHu8
	IFE1fXpgeAsq+tjMSnyPlTr2CIB08ZKvLopEI36DsPyqrRvqGfmwAIku40uQ6vFdj1Pj7Sniy1/P0
	vHc2IKs/5K2DZxBrqRC3+G9ApY1lvmXsEn+8SbDd75cc86yoxubsyCb8EmYC7pg3R2kF8Jmvd5lzB
	52qVw+a6Sr3/j9pHgXULhAX1C3AL6wt4BKHOgLkVNkaGQsg/nj0TZGPStkoyACB3mzmokHHoxmOMw
	6BZ3CyfXV0NkEsycFLGjH7OmXUXNxlcuti6ilbqdCTIuZiLPFyuQkLQKWTed0xybIx6NXTPMXl+W+
	fMYp6HEA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:42902 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc1L0-00000001LgO-3vLw;
	Fri, 11 Dec 2026 19:41:07 +0530
Date: Fri, 11 Dec 2026 06:11:06 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-watchdog@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	imx@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] watchdog: imx2_wdt: request the pretimeout IRQ with
 the clock enabled
Message-ID: <e1841bfc-3dcb-4f9a-9194-8112334fe128@roeck-us.net>
References: <sashiko-outbox-263037@kernel.org>
 <20261211122440.1167525-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211122440.1167525-1-yuanfuxie@stu.pku.edu.cn>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc1L0-00000001LgO-3vLw
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:42902
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 17
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfCDIJY35Yq5zgt7gPf21O23OtwYQWLypjOtT/0iXVO2t/3GGgiYXM+XFQ00Z1vwplIySD3fZU8hC3+E5sf/z1N/o3/JTKSxORKndjaMRj7ldGaigHvWj
 MvC0H6AdU6bV5XQZjtjU5yzva1D50HeYHG6Lke2UXq7t4oB+wdKLDxcURaJWvYJlaX8nGFoeRSEqQTdku1FAdog0qJ1XVJFX8idnoBt+Wrkh0UFA2/ayFBfL

On Fri, Dec 11, 2026 at 08:24:39PM +0800, Yuanfu Xie wrote:
> imx2_wdt_probe() requests the pretimeout interrupt before
> clk_prepare_enable() and before watchdog_set_drvdata().  A pretimeout
> interrupt left pending by the bootloader is delivered as soon as
> devm_request_irq() returns, and imx2_wdt_isr() writes IMX2_WDT_WICR
> while the peripheral clock is still gated.  Registering the IRQ before
> the devres clock action also makes teardown disable the clock before
> freeing the IRQ on probe failure or unbind, leaving the handler able
> to run with the clock off.
> 
> Move the IRQ request after clk_prepare_enable(), the devres clock
> action and watchdog_set_drvdata().
> 
> Fixes: 39487f6688a5 ("watchdog: imx2_wdt: add pretimeout function support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Applied.

Thanks,
Guenter
