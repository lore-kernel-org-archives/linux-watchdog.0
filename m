Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355798;
	b=CnwIo9dmcdO17fiulM/MH/aGd4Ru6IjBHvR675D4jKzhV1cgs5muHQiAgVrSYeIQcMBA
	 85A3cs80doX1SOgTaK8gBPOzX6e4hUQQp1o1Vp23HnNu/GDyx7ujnmRVYoXuw/vYaVGGQ
	 Sb89bN9vyhLuuX+k6v5VoNueINcs+z/LKeKTTsjNI0wi+j5ul4KYr1M/nytqkI8v26EU3
	 af9iCaPrSv92RZ8tBEFIXf5uOO2g4E8PwDiZM2Kj5RXCduCuUk1fic764WOGVNAMzHgDx
	 irDqd3Vei4xbGYKagAabgO9euoXn4BMdKNAN7xAweOBsXrZu2bT/SNyw7BEQqG1eawg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355798;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=QamuVzJgpx+V8xceaF2PeBFosE3/SIrsD6E1Fdis1Dg=;
	b=R37Ceh1FeaSXLGlhdsFCiddj9uER5g7gziPRiB8litLZeUu+i6wlvsALDD/MIntiLRyL
	 61YAjgu2cqMRF98nFsKGyy07rJP0zFMWgxO8Jf8TFZrAIlug5bq0AzuppXfWTXu+JeEqM
	 +tLG8uAekDcVwcyXdmPwru/0tonU6V2WO2J1xIJ/WQphZpGDuFpDvU3BLFaswu8l5YyC7
	 oJ/ewxf7WcH5gW0YcqO8orUHXHfzVl53YHONSN9FnR31rG1tdCqkp82QuE+LWbsw3UfOc
	 L6xYwO7eZ4/ejsjPEsUE293vZ8tgwXkACndAJXwIfVkvCCFZdVEcoa0zOiKBKLoptqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ujrH+zAD;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4348D606A31D
	for <linux-watchdog@vger.kernel.org>; Tue, 15 Dec 2026 17:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4348D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ujrH+zAD
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id dTJfxzt2Gyb4YdWLdxqvxY; Tue, 15 Dec 2026 17:29:57 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dWLcx48UbYsqSdWLdxVL5P; Tue, 15 Dec 2026 17:29:57 +0000
X-Authority-Analysis: v=2.4 cv=PIAP+eqC c=1 sm=1 tr=0 ts=6b217915
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=8AirrxEcAAAA:8
 a=r0K1Fs9XUto5O090RI4A:9 a=CjuIK1q_8ugA:10 a=ST-jHhOKWsTCqRlWije3:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=QamuVzJgpx+V8xceaF2PeBFosE3/SIrsD6E1Fdis1Dg=; b=ujrH+zAD31G5sJMY21XXOUZgYE
	v/nM2BR7wLhcTqf6MIO2wiAqGixWk5PUAIpVhfGR9zOdTnxQgyyinO08r4tiPTEuPzAZzUq4nt7MC
	1zb6SC855rYbrzAeS1fpNowUG0iPiu5wAmzrjc/EQMJTVr7P2TBfHTc8fZFA1rfBGJ5DD65L9F8sC
	jED1QgrNttTmrrz/KkZJwHOVXkVyALlPWwztPIJIGUb5HPPnHrKYGaJt/xzswhvIWtnJ6uxqEV6A8
	Q+5YzgasfiNQ1saPoLkVN5cTiO59rusABpXhMI5K5S/juft4qQWN0uocmi81/a3jzztBW44/uQqWp
	fs7OtQQA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:49846 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdWLa-00000001LCE-26Sf;
	Tue, 15 Dec 2026 22:59:54 +0530
Date: Tue, 15 Dec 2026 09:29:51 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Frank Li <Frank.Li@nxp.com>,
	Frank.Li@kernel.org, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Alice Guo <alice.guo@nxp.com>,
	LnxRevLi@nxp.com, linux-watchdog@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/3] watchdog: imx2_wdt: Use dev_err_probe() for the
 clock lookup
Message-ID: <6599fea2-1b39-44af-ac98-057cdbb264ff@roeck-us.net>
References: <20261215125024.2253228-1-stefan.ghetu@nxp.com>
 <20261215125024.2253228-2-stefan.ghetu@nxp.com>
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
In-Reply-To: <20261215125024.2253228-2-stefan.ghetu@nxp.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdWLa-00000001LCE-26Sf
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:49846
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 26
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMJs8ODz7tLj15qIQmBZyRpJnwiW7f8lDIy/Yt5zhYRatCXJr92pztr7q+AUnR1ICiePtahPsHRGhsNRkAytEjXncknh/Mtx2JB39YsHHZr9uMcXdNT0
 3RTP1agXxCykRkR2z9Qu1aj8np7VsoV1PO1QvuDrbdRwGV0QII+KqcMXbJFa5oBgXfw0BIDnYE5VJna+Ny0ZMCTs8aGuyIeKyfx6198wmoN+TkoLwxETpNk8

On Tue, Dec 15, 2026 at 02:50:22PM +0200, Stefan Ghetu wrote:
> devm_clk_get() can return -EPROBE_DEFER when the clock provider is not
> yet available. Use dev_err_probe() so that this case is not logged as an
> error and the deferral reason is recorded instead.
> 
> This is a preparation for allowing deferred probe of the driver.
> 
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>

Applied.

Thanks,
Guenter
