Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100030;
	b=lmvsxsMuVyYd4TX5Kv53ZrbF4L14CFAIgu2GbrpOr55t5EWowdZXE3+bokS1D8Q0BIUb
	 tTIKBkgrEqJWQkuM9qgG52jL0U85eyRb7RJokYw7HLYubfNUrmjSOucpPsdPMlJeFs1gv
	 VO8EAOkbYJhVMFXofiJ19GrOERrBRLkNnE8vpDXkA5jYvWups6mLUvxKeNukiPdibgF6g
	 GJkLIRC13tAxySWnR9+yN96QxPu36+rOvdluJyn6LkDgJM2T6ZcaotZSegP4FQCha732B
	 uy+HEykcSjcf5Cuyo/5ew5YD4FhubsCDX52k+wKwH/jq/rLDb00Gj0ZluwdNJ4wolWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100030;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=BaMX7mzTBVMXWo/XAm04lHsIte97TnJ946nOwNpXkZw=;
	b=Mh/2zCtBETnhrmpggUm6Ap8sBPdgCTZh2KG+7PfV6wSixv9xnaVpxUdfPKuBl4KQErvC
	 73HU283g0uM1c9ejbltUj5P7uok/heF0O7x7IZyGkBrY7M5m5aL+PKQPy6iZFSHDCodTD
	 MKYUj+Pajt7eGJqlYYQN86vViOCz3IclWQnFL3xFQvCUSQyDjJTjshROSLr9r8X98hY4F
	 R2HP8EjqYEWN2pO07VNnWYN+GyIADe7DwHVgy/DUcQn4nxKcI0Bmh67+IQdfl7UiNXqA8
	 M/OV0XXUkbtbKra2TgVaWhNz+zSX2elkT5kyVeFzixkeSk7gT1Ad6r8YRxpIEbfKwww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vtCdmPkl;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16CA5606A31D
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 18:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16CA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vtCdmPkl
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id cQS3xdh96VK9UcRoLxbwgr; Sat, 12 Dec 2026 18:27:09 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cRoKxOoHi4QrncRoLxz7ti; Sat, 12 Dec 2026 18:27:09 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b1d91fd
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=4ahcFZUeI-iMTDLcxzEA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=BaMX7mzTBVMXWo/XAm04lHsIte97TnJ946nOwNpXkZw=; b=vtCdmPkl4PvfggRVdBpOGVWbLN
	usw41SmLqOFDlrc98YnAcG5pwww3iIeNtuy0LnbewM+cLb1PO+7ewuB4yjziR0hVMiuRvdn3AzCiL
	A3xZO0z0k74HOcmAz5N9gJtcsP5ft0EE3xvEom9Ta/jEq9Y/izJEJrSyOegDJTQcnFXF8/BwxI6Ee
	cE91VcczQbFgjjY3wjuxonOhskBnxku+iqUqq9eNVdKlViWtaIUvNGiJTAvtrroP/R7lnt2Od10hL
	PZhspZJGqsM8j4x1eqUABhZD6Dt9SAVG/BVCX3B84s92yBNocvQEeoj5Lg3zlCgkVNaWXUnxsUuE7
	Sc8z7p9Q==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:33832 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcRoK-00000001kQ0-2Zad;
	Sat, 12 Dec 2026 23:57:08 +0530
Date: Sat, 12 Dec 2026 10:27:07 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Rosen Penev <rosenp@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Wim Van Sebroeck <wim@iguana.be>, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH v3 5/5] watchdog: orion: Use devm APIs for clock and
 watchdog management
Message-ID: <99dba2ae-4d4a-4946-bd28-8a18390747ab@roeck-us.net>
References: <20261211221604.263555-1-rosenp@gmail.com>
 <20261211221604.263555-6-rosenp@gmail.com>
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
In-Reply-To: <20261211221604.263555-6-rosenp@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcRoK-00000001kQ0-2Zad
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:33832
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 60
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBnHJ1OJpI0x6HXtaf/muxhFXh31ZId3AsTQSUho9sbONnH8JzMlPGcG5Z5Al+4y2TsxFfsAU1ZaAgCCQVinpINgz6DK9rkJpE5zNHkH89GkprtkEkgb
 dyowpUDWCS9thZs5l8BnODe0rylaHydeh0m6+uf0y8t80Ja50rTl45x2e5NXvn+tff6oYV0/i915Ks/BlPqwegj2nmka7041vFpuLN0m8E2uJndbXrLtT6//

On Fri, Dec 11, 2026 at 02:16:04PM -0800, Rosen Penev wrote:
> Replace clk_get/clk_prepare_enable/clk_put with devm_clk_get_enabled
> and devm_clk_get_optional_enabled so the clock lifecycle is managed
> automatically. Switch to devm_watchdog_register_device to eliminate
> the manual remove callback and the disable_clk error path.
> 
> Switching to devm in these functions is fine as the proper
> platform_device is passed in.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Applied.

Thanks,
Guenter
