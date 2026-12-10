Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866787;
	b=VNvtjc6jZGDgfwTYMZrWoP5LCC9zxwiiLpdiYHK+zWmMIIrr4mttiTO2j+Cyg1nWtCUk
	 Xvh6ElNqNvnoRuU9WqtQKGfAva6od8qTv+EHFGxUJCswVWdfdzgr52Lq8x+NMTKVohBfn
	 KlkjgBKM8FcIJ8G3KdYRXu5TZYhObfjgoEr7KG2FCBzLfta9p/tW27SOzFKI+FrQ+S4R9
	 pgmYaC9YB+LKR8K2WSTNbG7b21xXzQeCiq8D0sK6nH6xoYqOEQdjMurLlzujA6qD10dLa
	 JJGWx37zKA1OUph5mutnn3umPgrNmJHlTg7NkVQMeUIY7KlvnPaszBqqtPC6SAqP3Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866787;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=QQydr7GsSgxQHiHBWCJynGx8rXIYKfB0oxe/jc/H4Cw=;
	b=vgVEAHMOjm0wMKfBRE2+I95pdnhxK2BAqWkKTrajBkr+tx6506Cn9fOehGWVnOKA8Etz
	 Fyy8GYN9+PhkZkMBjsEMdo71RShEKIrvU6AalieqwPOI1U1dZekNuxeWmZwV3UisH+AQu
	 h/l96LqgN3XMINgAoHE27veWxzmTFzE+fybaAuRd4Fotv03ZclCnD67Jp5hwukiJFql4a
	 de/9mW/MgyJH4/ucb3eGqdcJSI/p58uyEBQNzBlBkKtsPc1bFPYzAMCHr6rjoZqTp4Yxf
	 y27m0Ypt18hyIFk1rkar1Ree2xNWcDxTQ2V2F78kk6OFfC9qtxrzSSj3qs7IR8DXmAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=BYLXcndZ;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEAF3606A31A;
	Thu, 10 Dec 2026 01:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEAF3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=BYLXcndZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796866784;
	bh=QQydr7GsSgxQHiHBWCJynGx8rXIYKfB0oxe/jc/H4Cw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=BYLXcndZZXv7WeT1fJP11Xpms/psqBCyRnLSCZg7hIJdVr1OSPW/lUwE/PDFbrkZ3
	 LAvPH3rfj4L/oFCaF9CFrq5D9h9Bv760l7aPl78Yci22sMA3YuNlGr0sLNmTat6N+7
	 RxhltcXXWFhZCZZJ0jkrr0t6XqknXpKR7h9WnPemgxWlRgq1FuCNKGh4PejVQ53z4u
	 EKsXd3G3sg+JuJWcVWcNJthap+GTg10dUdZK+dNKvmoNQbGV78sO8dskbkqHD7s2si
	 9+f92cMSbjES9KKh4GgU/YYb0fnZHaS7mM9MNHQujbQumglT4EybOWtMUHUiW86Mv8
	 0XmkGB00p1PJQ==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 6BDBC6017F;
	Thu, 10 Dec 2026 09:39:42 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Zi-Yu Chen <zychennvt@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, linux-watchdog@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20260804070351.1846165-1-zychennvt@gmail.com>
References: <20260804070351.1846165-1-zychennvt@gmail.com>
Subject: Re: (subset) [PATCH v3 0/3] watchdog: ma35d1: Add support for
 MA35D1 Watchdog
Message-Id: <179686678238.2363143.7633010150326459382.b4-ty@b4>
Date: Thu, 10 Dec 2026 12:09:42 +1030
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0

On Tue, 04 Aug 2026 15:03:48 +0800, Zi-Yu Chen wrote:
> This patch series introduces watchdog timer support for the Nuvoton MA35D1
> SoC platform.
> 
> The MA35D1 watchdog timer hardware provides a programmable countdown timer
> capable of triggering a system reset upon timeout expiration or generating
> an interrupt to wake up the system from low-power states.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>

