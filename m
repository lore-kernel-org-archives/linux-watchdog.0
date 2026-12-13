Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177841;
	b=lU8LYajq4vuPKterrDbygWWdlY7h27vHF20MQi+3PyMzRf7MTh9a1na8XJd//z7KwLQ/
	 nw7SR8NyD/spET828TgQUmCfDYvGx6g04SKneRBfTCSHekg7mBMsDxTSgGt+ZryRC8WKi
	 hGgVhrAJn+eVGpMANJjwD9whV3m6SXqfXCTuFwzr3mL7CBSIbpc7gDnJBtB3+U68f5pUo
	 YNjmzs3ti14PR8oihcFTShglGNetR/FEk+zZHK+s9LnFWAJ6GYZq9DUoHGN3br/kQkNDc
	 HS0QleNV5pmTMKp55pl+5jWH7WpYEyfBPwKErtO8ipoSMUkl3Vbzv9OTJH4jmg93QRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177841;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=03JtFZzmm5c8XljHO+fc0Fk0vjVr2/D4g/UzMA1XdUI=;
	b=rBb6XihFVlt6+pHv3lyEP0t7AqH3pyvKwckorsJvnTfChP/3ilHhLJBqsts7KrBUl52v
	 pdQCz7zurPuTc821VmD1poiCyFUITUIssLj6CKnT+WVpCR8xARs9/NVCozGS3cEJ2m90X
	 +W5erCzyyntRQQfrnG+SuaJlmg/6FaU7dzY1wp/LXi/5MyYcSDfsk4ddBavv6MK2bQPvp
	 trGUT3+W87xYmDs9fth+X/QMARhgdjqFtoA7F+De4tmdRoKNzcbbwdfG9brqwGDOQK2QV
	 JwWb/l/wLQb9xHnLYau4jNQKZfGWKnPLPxNnzuM2reKhpxojmMpV1Lsg5AX3PntHH3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=NfB2ewT5;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCFF606A33F
	for <linux-watchdog@vger.kernel.org>; Sun, 13 Dec 2026 16:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BCFF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=NfB2ewT5
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id cNcIxowsEyb4Ycm3MxZUW3; Sun, 13 Dec 2026 16:04:00 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cm3MxP05iZHbucm3MxxZsF; Sun, 13 Dec 2026 16:04:00 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b1ec1f0
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=CFK08d-iCcj1knPlhb8A:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=03JtFZzmm5c8XljHO+fc0Fk0vjVr2/D4g/UzMA1XdUI=; b=NfB2ewT5zVtEOacBRjxtlzAzwI
	+c3lGHttGNnAztErJ2vhzRa64FVIzb/Di9xc2Wo798JWUIS9bd8074oN6JfZr2SmV72HS/D5NKhJc
	mVg1VBAK38zAgGrXuluhwX6ICvn69QLQweJz1dQKfNi2aXyJhulX6OCm/QY3KPbh9gXE7lO5tROFW
	fx4UDv3Fj5C/Etqj7tZobXz+6IVaPC7MT2xbdhT6sfixJU1b+7V0lOKMe2Ws20+E8bN/4+BQDGJ6x
	5/qnaayAr4sSIHzzZq8lSBJkpqgf/nliLaUuoKv5ybLJ/Ys5L8aYqfQfOsybF35bTN1Zsy4R8ri/K
	Z3CI74DQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:35006 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcm3L-00000003Vuw-3HzJ;
	Sun, 13 Dec 2026 21:33:59 +0530
Date: Sun, 13 Dec 2026 08:03:59 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: sashiko-reviews@lists.linux.dev
Cc: Anatoliy Oleinikov <admin@wizle.tech>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-watchdog@vger.kernel.org,
	robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v3 2/2] watchdog: gpio: Support enable GPIOs
Message-ID: <2aef69ea-35a1-4109-b3db-64545aca5263@roeck-us.net>
References: <20261213-gpio-wdt-enable-gpios-v3-0-bed05f98a94c@wizle.tech>
 <20261213-gpio-wdt-enable-gpios-v3-2-bed05f98a94c@wizle.tech>
 <sashiko-outbox-266562@kernel.org>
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
In-Reply-To: <sashiko-outbox-266562@kernel.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcm3L-00000003Vuw-3HzJ
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:35006
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 11
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJVmjXmgMwfjSOrNokTt8TMGi08GqMmXeNHklHix2U6NMD2y/+tESCpiYrtrR3A16GqVvz4g5mzEzwn6D811J4P7PRVJ5yxCFm/7DSolSY7K4/0s0BxC
 kMyT6u7ParRmORDzrnR6JELgbQqkfHJchKEjD/vdpzZiiaBAfFdocq3Yfd+6BtSXT1gN4C3m9eIMx4WJqsbtNNxUmUesDJ8xYR80qOhEm0F5/Jdt0a9eD+dL

On Sun, Dec 13, 2026 at 09:30:04AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] watchdog: gpio: gpio_wdt_start() leaves enable-gpios deasserted
> - [Medium] watchdog: gpio: gpio_wdt_probe() disarms bootloader-enabled
>   watchdogs
> - [Low] watchdog: gpio: gpio_wdt_ping() reconfigures enable-gpios on
>   every ping

Looks like real problems to me. Please fix.

Thanks,
Guenter
