Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663559;
	b=KnRpNy10T/bTrIcc28COfC5njtoeaMxstL5P9cREsRIGbt0YuVOhwi1s/60JluDqVRQf
	 fFqj4lIL1AOsAjW3oRfob7g9KyUIWmjhTa7iWXW+jmaR1dFdVDzjxa+NdlUkxJhhDd1c3
	 WuFYeZykwugpDTKzRKhMCGaq1El7OBfms70VfizJwdpFrLaRNBotnKPmNKIYy9ZawEB4k
	 zkh46L7/eVrmdYN9hIPfMC+AcX81GEK3vhxFejitJ9VPYMEx1wuOpXZsGU6l0gy+jCeQW
	 eCB6c+82IE4vO3pwJCxPlfqSbHOeZvAztMUozPgxazsoVMk2gshhjvMF91KHj3t+0qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=rebM25P69RDfDTZOY8H4qLALRpA1cQLzewvxMx1z7qM=;
	b=UCG75VwaHTSC0z6otGiTtwNgvF8hrkbYxeJMiSzMuKQhw5CPd4zDVFU3Ab3h80QSNghw
	 d0AheFcf0S4mul4v4mMmWuiJ+pIDtSoXggEGiNtwMcgYqbtYbha/ZVsQQoThsQMYMxC4F
	 3hOYwOhiHWOBGQ8C3zNQ0u6B2zl/aSntxj/2EqR054Xgp5I2/dgJ0T3jpx2Yg5GGryvib
	 wgo+LE3YUYKTlgS53h49ixjt/ZsyHy7MADCAbOk4/CiMNx4VeytqmL70rSLTl8r+yAYmo
	 rMau926ubEkUW/wCUDvTWMwc+3PjT3QCbneCSlnYcovwZjqPHEzepzEIjujsg6hBv0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=M617lWjk;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F08606A68C;
	Wed, 30 Dec 2026 20:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F08606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=M617lWjk
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 9E295E8351A;
	Wed, 30 Dec 2026 21:45:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798663552;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rebM25P69RDfDTZOY8H4qLALRpA1cQLzewvxMx1z7qM=;
	b=M617lWjk6I85yHj6SS7bjSgaZ37dhAAvG9K/sQYND39LiK3FqqtavWYgCw+OyUqP7r5mpW
	LwH+kY5C57FLHqtPqxh0zOcPu0CgwWuY0vSMrBJw2NDoXAAA0JzixO4yaD9as6LkEp9NIs
	FFmV8KzIJSabKMA0vkO+fqxdVJe7zYAZq6yFeSHRcTDw7ZLVfJBJnujcn/gq4Ex+Pp8aHG
	hAqjDfoakDaCxbM2O4p7BxkufC5LE0PpJ5vFPSkzP1YRUAkIdZu2hXrGxYjZW0rRQfREUe
	c6Bkb1RpvjKrqW2GpgoIvDkqq72FxrYHtJP7xeX6hBwWoOXPdPiW3M0d4/haEQ==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id LqThK8MEWwE7; Wed, 30 Dec 2026 21:45:52 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 30 Dec 2026 21:45:52 +0100 (CET)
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
Subject: Re: [PATCH 5/5] hwmon: Add driver for the Hasivo switch management MCU
Date: Wed, 30 Dec 2026 21:45:43 +0100
Message-ID: <20261230204543.1926422-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-293273@kernel.org>
References: <sashiko-outbox-293273@kernel.org>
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

On Wed, 30 Dec 2026 20:09:20 +0000, sashiko-bot@kernel.org wrote:
> - [Low] hwmon: hasivo-mcu-hwmon: unused array_size.h and indirect
>   bitops.h includes

Right. Will fix in v2: drop array_size.h and include bits.h instead of
bitops.h.

Carlo
