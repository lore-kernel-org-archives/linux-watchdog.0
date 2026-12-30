Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663546;
	b=C+I8m9fxqfi/agIz3zc87ypPrNwrg0s5jVfjb5T+2ixjYdXOgjyc8UstZ7I4NzCRapol
	 dVs4SRWiiAJFmaCwnpT3bPIyDkVo53nzPHDdLpnYMgzcLFuedTiH+IEPy0a+JjsYXiEk3
	 By/7WLTnU5fhxsyHSy1TK8bCMGJYlzvbOInddqTwCRWcbLhFbHx1YoL3wb+DXLXYHrvow
	 n2hT6qgCxXm+x3C1Ggt5PqZw3PnMepxNioMF2/mbqhbOBDS5sPeYmh18XES+T1qJqhxxC
	 tLoSyUUcNuaBLKkc9vWV0Zw/w3F4/PGkagQdn5t7Oop9CD92MySNkWPut8wjtv61PhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=bllno/+Wlfn2llhmovRp3wOYNdHj5GrBoPXWi7xOZzs=;
	b=YeqncN9Cu6zCiL4g2RbcpW6qCElz4G47ztLv7d/yw+3wIB1RwK+DLLYG7N4Ki/VUX7Yd
	 82qtX1txdFH8g4PXEQAxZDZWXOfr26eudWTKr6Bx3U2PGIPFP1XOOKBtsGcEIYpsKEb9O
	 em6IIpsdWa8E2y1h/LxOvid5tkHnxiB0AJkQNdZvlo5a9YJZjV4DMfr+bPVYYgqe1ilxx
	 i4CXiwWaD3mYw6dMKb1u2/Ew4HjwrBSpS/qShoFaSChUqN6QTp1s4RaG9W6C566eQlLY7
	 wn2QcnA7dHhl4gjUkQi0Z8654T50tg7mf3IER8fB8/zsexu0YrpPE4YqPK9dDpQTYJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=aGmXjP0Z;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E34DA606A684;
	Wed, 30 Dec 2026 20:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E34DA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=aGmXjP0Z
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 218CFE831F1;
	Wed, 30 Dec 2026 21:45:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798663543;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bllno/+Wlfn2llhmovRp3wOYNdHj5GrBoPXWi7xOZzs=;
	b=aGmXjP0ZM0AjE9vHhUGo24rTwgYmFbmciBRvAyeNLKq40vVsSy2Ga1Ci+6zuGDPRdxfEs0
	1JpeKMga2xpoDhVABkIs0WcRT1PRu+e2bmYZ+bbySLFo/nJyS29CBiFHCWPs3PwWZpY0X6
	dioSfsUuNHZ28BMTkZYWMZ4/fzbQAUUlV0YxmnIl3+9q5S04JwnM+k+RIBqkosaGQy6bx2
	rGk1m2TVf/jyI6z9vTjT2IW+PBvCaYdlSndYL51bww6t4mi29KLN27w32XndNPSWaiQc5W
	zbiNzH1r7QVUJFHw7PuFUYWRzrH2s/zEtDbidbq1nmwYhA+livjatgI8fVafBQ==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id ZCW7UNOTpL6A; Wed, 30 Dec 2026 21:45:43 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 30 Dec 2026 21:45:42 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: sashiko-reviews@lists.linux.dev
Cc: Lee Jones <lee@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Manuel Stocker <mensi@mensi.ch>,
	Bevan Weiss <bevan.weiss@gmail.com>,
	Markus Stockhausen <markus.stockhausen@gmx.de>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	mfd@lists.linux.dev,
	linux-watchdog@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/5] watchdog: Add Hasivo switch management MCU watchdog
Date: Wed, 30 Dec 2026 21:45:35 +0100
Message-ID: <20261230204535.1926399-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-293278@kernel.org>
References: <sashiko-outbox-293278@kernel.org>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 30 Dec 2026 20:12:02 +0000, sashiko-bot@kernel.org wrote:
> - [Medium] watchdog: hasivo_mcu_wdt leaves min_timeout unset allowing
>   timeout 0

Right. I could reproduce it in QEMU: after WDIOC_SETTIMEOUT with 0,
the core stops pinging and the MCU would reset the board. Will fix in
v2 by setting min_timeout to 1.

> - [Medium] watchdog: hasivo_mcu_wdt_start() leaves MCU armed on ping
>   failure

Right, also reproduced: after a magic close, opening the device again
with a failing ping leaves the MCU armed while the core treats it as
stopped. Will fix in v2: when start() fails, it disarms the MCU again,
unless nowayout is set.

Carlo
