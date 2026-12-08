Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743737;
	b=m4RgPQa008Or1x1Ud51pcj/2kt/ICewjRjLVgqgZXd0VzPmGo0EQ15guUreKCltfDXAU
	 wc/MGBOs1yGY5lsaa/mrq3hDzcLx+4JE/ZzP6bcIbJNdtQqureuQv3n9xByVny5AHbqYW
	 E4TWOkw/Qx4AfOHnSAN4XM9oHIsEELCBrm7tK4D6zEe8bo55JNoNBjQw7ieav57McPwOQ
	 7+KAA15LaF/C5XACpqLn98x0DE1JHMmGliWHUifp02mdPnsMmqFhzR4R37UCxKKUZK/xP
	 08YJEDyFlUJCWoz3BjmmZ6OCqrdTEbaWzCtIgOxDSlh1ZM8iNe+dxGlosSTCNSyRKng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743737;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=8noDNUxubVbsCd/j/6fSgzkMx24thXKUF/lqmikLrEg=;
	b=16ZCNL4uUVo+hZuwQapfgAkYAAW1gcIo6qaDfX/fZgSujqkezf4XEmVMP3OfW800VHqr
	 1HE6E3pbITxZocbH46SPWQKPC0P270QjQpxlXjkxejXG6WiNgsyEAbsN8tDDNY8rYPAzQ
	 uTgpVTaKray6ppX0r45Vry7LLkBdGC3SdUijxLns+ypwUEOaZKrztW0T0I5vuuQPVWBgY
	 84Vm7DQbAeUF/T8AuVqOigYakP5lMlSEIl8qvkQ1l4RvpDaJSnax+j9fSeE3RRL3VllXR
	 hYMKPSTlSLRA6p6A2b8aI1+DBh9dVv4Y3OHeiYBreN0JiYW+jlipQJ8daKHy2mSldkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=WmMDzlXF;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A103606A31D
	for <linux-watchdog@vger.kernel.org>; Tue,  8 Dec 2026 15:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A103606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=WmMDzlXF
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id at6yxBpmjVK9Uax7gx0gfM; Tue, 08 Dec 2026 15:28:56 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ax7fxuUZeqJ31ax7gxyPG9; Tue, 08 Dec 2026 15:28:56 +0000
X-Authority-Analysis: v=2.4 cv=X5VSKHTe c=1 sm=1 tr=0 ts=6b182238
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=RjRTxT446CW7d9ZSjxUA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=8noDNUxubVbsCd/j/6fSgzkMx24thXKUF/lqmikLrEg=; b=WmMDzlXFdJ4igzldi1R/EwJw1X
	eD2ygBFw2Q9ypmv4U9B8JMk1LJ5/EX3oMcovuhXCb4eQ06skCs88b6wVOVvPdxWe7ZqBKmSbYGI+V
	sVLLuDbwz0tIl8tBEZ5/DrbhBtqSRe7Bxkm0iHl+PfiZ6h+iFyyeB8aIXoLE2oHH5lXeDBuUBEiAi
	Z87c1cG0TbKCHAMr4d3/J5DAKC8/k9b6YlV1A9eeRSbmHJAZZ+Y08wdz9dxstOGzO1BsWFc+oNzTC
	s/v4JXLQfH7FZjqtaZs+vn5kFLh/hJtLSPV7AxfL/cikRFNxP5CbdYqatRWTwXoDImHNZgt6KCQ7I
	/eLVY9qw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:48376 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xax7f-00000004Kg7-2cMt;
	Tue, 08 Dec 2026 20:58:55 +0530
Date: Tue, 8 Dec 2026 07:28:54 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: linux-watchdog@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>
Subject: Re: [PATCH v2] watchdog: sp805_wdt: remove redundant GPLv2 license
 header
Message-ID: <bce0a121-e253-49ed-bca6-d4e109de9344@roeck-us.net>
References: <20261208060628.92117-1-enelsonmoore@gmail.com>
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
In-Reply-To: <20261208060628.92117-1-enelsonmoore@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xax7f-00000004Kg7-2cMt
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:48376
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJrNleyndkibHtESGjeDwwOyQWFLPhClwG0nM1OawAmcC6jh3vyyMt/hKvPg5TTDoEBEfze0pIVMJyg7CVlj94+xvU/Wm+9uZFq+fh2rH27WXSfGM61j
 P98Pch5lt7j8AvNV72kSFSkib+3mx3XbvSFKIdvi0WFN06I9Ooon9mboqVGZ8d7ld9mIauzPsrgYXAGKDbFVobb9/PVdVI/H3MZBlHZKiRPM34yQe4RT4Sl2

On Mon, Dec 07, 2026 at 10:06:27PM -0800, Ethan Nelson-Moore wrote:
> drivers/watchdog/sp805_wdt.c contains GPLv2 boilerplate text in its
> header comment. Remove this text (the file already has an
> SPDX-License-Identifier comment). Also take the opportunity to remove
> the (outdated) file path from the header, which is bad form.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

Applied.

Thanks,
Guenter
