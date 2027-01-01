Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844655;
	b=YIJHz8+nam/YQ55Siy4gM6aXTSsR5f8GVo0XoaTsb+JkrbR8MKlB+JcGi9y8Rcbng4G+
	 iKKHoUmS4pLtYGA+5cUFupNWLl2lhVrfc0qUzBifOsF38Z716Ht33gJgmYIwfCIe0lfmf
	 rV3lSsRzpxmwC4eKkHD4DWhxQ2eBAioNY0ygt6ygL43SBxSHHkdubUkPjFOyI3z2MZcNR
	 4lgJjqiLmczTBocO0Q2xbrq7eKZthFnFJueo36aOBP684/F/Y/H9P3cwyorK7vb2AQfwu
	 ZZ/S4j5k+2jh72l8i5YrW+jLJBl+nU4FeDMcQJMZ9Rq9QohVV8uXCLBDOWGNUdVXBog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844655;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=AagSOThZw2iOo+JufFozU6OA5OBIHA6hSGQYHmvqcnk=;
	b=4sIhMNvwtOFPJ0BuqJ1S1sYd5b04VYKx0nXG08rAtVBVed25juioNKBKT0xWdVG+Z/13
	 WISBcjyT+NGNbcb/yEweTvGpViWTAgwVhO5uvm/5cSU306ujoal2Srx4+HAQ0UQqS2DUx
	 3xxdvVLRVojGaVp/TOTXbJIvgm1fw2tOpwCvmAZ2oL/D737x5Q4xFN5HoxnaK9AQC9cby
	 4v5sGAJfe2Tlxz65CCkgXnqvuRRIafWitmeUVYZHmfcQIxOx30ttFxZNJVTGE9tNi3vWg
	 yej+nG3PoJi+YQVPUPHpDIvtr43W1mHiCkxSyUlSzkRQpYb1hduIExIDbBZul7YFWRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Jrs9PK3e;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D20606A684
	for <linux-watchdog@vger.kernel.org>; Fri,  1 Jan 2027 23:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23D20606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Jrs9PK3e
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D0DA21A03D6
	for <linux-watchdog@vger.kernel.org>; Fri,  1 Jan 2027 23:04:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9CC7A608D0;
	Fri,  1 Jan 2027 23:04:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BA9F71155006C;
	Sat, 02 Jan 2027 00:04:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844653; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=AagSOThZw2iOo+JufFozU6OA5OBIHA6hSGQYHmvqcnk=;
	b=Jrs9PK3eVJxWC55MrCDgbM5CaJNLEOUHbtGx3H+3CDMsI2JHaoYcQ+M+Ot/ZWxJ873lk8S
	TrfZ1PqKbxDuc/+WP3DEuK6w0b2IlfN9sCVjkN6ZstZdJ/w3UGxQ28XxVuxKOzLjS9e0k/
	6R8dH6mqcOQIqNgLbLH7NPWwnFie5sRpDk+FHIA0TfXXaeDBucfsYyC/1PTc/I8Ajl6Ncz
	9MIJftwSmfhu4/6A0q4LcFCM5CG6QOtpLX2koYQXjWa1sqgW4uiD5+5T0m8QdDfynmBO0d
	u8/gqX/zIvbk0KE8scJ9mjljw2TcWJRrhYwD35oQEMi2qR3dHUh8CEQyTuLnWQ==
Date: Sat, 2 Jan 2027 00:04:09 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: linux-rtc@vger.kernel.org, wim@linux-watchdog.org, linux@roeck-us.net,
	linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] rtc: m41t93: fix missing subsystem dependencies
Message-ID: <179884453906.3048436.1990394980603963698.b4-ty@b4>
References: <20261130133853.87210-1-hppiscas@163.com>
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
In-Reply-To: <20261130133853.87210-1-hppiscas@163.com>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 30 Nov 2026 21:38:51 +0800, Pengpeng Hou wrote:
> The M41T93 driver creates an SPI regmap and, when WATCHDOG is enabled,
> registers with the watchdog core. Neither provider is selected by the RTC
> configuration.
> 
> Select the SPI backend first, then select the watchdog core conditionally
> without silently disabling the watchdog functionality.
> 
> [...]

Applied, thanks!

[1/2] rtc: m41t93: select REGMAP_SPI
      https://git.kernel.org/abelloni/c/37470489e87e
[2/2] rtc: m41t93: select the watchdog core when enabled
      https://git.kernel.org/abelloni/c/fb76f0d3e0b6

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
