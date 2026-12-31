Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723958;
	b=rmwznbHrvuHtsies26saa9jQRuTzftnHKwfMTr/xXPwUCmhcLnJ553PWinc/XgWz4GUr
	 jHYiVUDNtCp17sdKB2MeHDGm3WrrwJsmlEYTlQkqe9ur14sXkqAD1uCo+QefolZMvcXGT
	 z4MbwmzxVZLpWdz8QNlkutr/Kj5cuSQtzOt96UWzdL0dmpHt2+jOoeDol2vOxmDL8hUAw
	 KmnlL9mXtZsAGuqyIrysz2Ldsl57oh9pcabNqokMU2QxKIA2FouAG7oQ5ICCcykL0/XEO
	 Pqs7Y8aGwEHKOefvlAlIxFHDD3Jj0tPXro63wo85TjjStT9a0y7bC/LCtWo5Yp9gzJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=+ZoHzoZo9nD9diu06m/zjB09DFag4c7pMYM8nBXAYfE=;
	b=lNLiu67TyKIHDaPS6il6oswSQeJS+yAjbnA396azCPxI9E4g+w8mtzWLOzUdvc/d4l+/
	 bUjZtMYjNRG4HdTBrBMSG3nOZ6TtSuLaK5KFs2HaS5RpkAL4CSNQxU+aduRDJb8SzHUNd
	 K+LPluitQsZfzSPSQKF92YlhRqmFbk3GhLHTBbTIpSZbMFblq4WJ7GkeeIqlcYi2AUPuk
	 ufAvkBOxHV+d3MB1tNRXmKnc5youEasWAKYODB7eInOnfBDMQYR5BlBRNCJxRkCXQ782L
	 jgzs3xpxUtfkNibSwJl5n9p6quF+Q0fB6l+Fz+1k/WkxHk1EOcC4kgbL46O0W6UkizQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b="DYKHcr/l";
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571C2606A68E;
	Thu, 31 Dec 2026 13:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 571C2606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=DYKHcr/l
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 86A49E835D9;
	Thu, 31 Dec 2026 14:32:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798723956;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+ZoHzoZo9nD9diu06m/zjB09DFag4c7pMYM8nBXAYfE=;
	b=DYKHcr/leEE8LsIcgsqqluPFG9GtcF4aEzMwYMcU4nm565mVlr4FgdpH4YzxrPbqgCFSOA
	MloG7On2nTl1Tg227slpgvtRUS9kL6k3CzquJWwFvsg+xegh7SrYGkHBK0Kt6GAYFZRqyM
	EgAVCYRb1TEygil6S8yNPialpwKOW3O3i4nIjbAzPv9aPquoiRAJ9sjMNI554t/qxaAY8j
	/sz3joYGxorV4ZDV8dcCYRijzIuZUpiy428tKIfFnRpOvCTfZsfQWZVFiuvs0WJpJGQ6iW
	n9uHpEiv+PlSKbSQTDxLyiQ/8C2kXbbP6bJK/9toamsk9QBfTkbLgKA6bX/3xg==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id lnsIM6vLkL3E; Thu, 31 Dec 2026 14:32:36 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Thu, 31 Dec 2026 14:32:35 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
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
Subject: Re: [PATCH 3/5] mfd: simple-mfd-i2c: Add Hasivo switch management MCU
Date: Thu, 31 Dec 2026 14:32:33 +0100
Message-ID: <20261231133233.2074067-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231-fossa-of-sudden-tranquility-0c18e7@quoll>
References: <20261231-fossa-of-sudden-tranquility-0c18e7@quoll>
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

On Thu, Dec 31, 2026 at 11:43:44AM +0100, Krzysztof Kozlowski wrote:
> > +config MFD_HASIVO_MGMT_MCU
>
> Where do you use MFD_HASIVO_MGMT_MCU?

The watchdog and hwmon drivers in patches 4 and 5 depend on it, and it
selects MFD_SIMPLE_MFD_I2C. MFD_TN48M_CPLD and MFD_SL28CPLD work the
same way. I can drop it and let the drivers depend on
MFD_SIMPLE_MFD_I2C if you prefer.

> > +	tristate "Hasivo switch management MCU"
> > +	depends on MACH_REALTEK_RTL || COMPILE_TEST
>
> Why does this depend on MACH_REALTEK_RTL? Is this a part of actual SoC?

No, it is not part of the SoC. It is a separate chip on the board. I
added the dependency only because all the boards I know have a Realtek
SoC, but that is not a real reason. I will drop it in v2.

Carlo
