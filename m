Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855115;
	b=ew8r5Y4HQ8tUOL93AdluJNj3ZVN534OHKSK6IHGzjYbAkptLS3M7iw5jPgXqVbu13Uz4
	 SVWiXY3iHadTSghxGE/KZnwhj6Oe2G+W72YHRBt+H+fssuvrymT1hePKJgjK4ve+mZyiI
	 2sKWGQgEuGPbXQlhUMrcm5HokiB7RKVR3ljvXBWEffFfBQZtnW5YNDZJksuLjqsndxiJC
	 eUPINuZtHRtNVJIL/pS2jNlZNDxyRvaUK02WdvfG0GyuDn66oNU+aBEFYKoB5yeZ57vjk
	 TBhDvuFzisioMO+kI8qJjaJN/KZn0jS7pama4Koa/khYsLwpinY6rDRsRt/TCXu0Vfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855115;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=OQfB1Y1rYoPUtVYhvPjHwuw+7eatAzWsB6mCfXgWD+s=;
	b=5s4XpqNsbxrdYoJkQUZEzsmThk/r8tFs/8v4etBj+7w23jOuIvh7Z0EHt6wN3UonerLX
	 rGJf4xSHPl1vHdHi88vkk1QYi0mY4rs9r7+0cf24wfGjygZS9NuVND+A7LUZr7BzHT29f
	 b5MmN4jvToYn12A1BqxKKDd0hoSQpPLxldowatOmo0RiBrRdEgD9SKQA6ryXoT5XiqAdO
	 0ef4FbPN/uEG+kdhjJg4AjqVTTlPl4KiTLok83zGu73fX0yDtpbEOQ1oDnKev7evItVvr
	 zV+fvCHbBEezxLE3zSjtsuAeCfeCFnS9zhsppuRDwrw2xEYYydha8q+bdIOpTI7s3Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=RxFjuB1D;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96024606A685;
	Mon, 21 Dec 2026 12:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96024606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=RxFjuB1D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797855113;
	bh=EM4ytnpVazA7JSqc/S5vAhdraeFiQD5HhKNflqnhApU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=RxFjuB1DFefD7TRNf06m8SjkjuiOmp/KhFn6Vl2ejK+p/deBk7IxMS/mP4udRdmGD
	 t4gLIBBOM709JwsL4BCCgERYxYFKFVodzW5i/TvLKfCjZ9fYd69t6MQA86WthIFFPW
	 j+Dvdjo25tHInlmmASFleK6fENJplSxCl3kuCHixr/SX4MFv0hu+oUV5z7N7E+dZtk
	 oRZy5DA3PlYDAUBXvRuvN/wFSUnBywRaC8Z7fZZ2yP2Xd3xsENCyM06LvoejTr78wL
	 Nux7EhHT1s4Ctjr/fqSdXGdi0KQWe4EdQl8aQ1q+PBUDZ2nj2VCoF3GVnOMPGn7V7J
	 L/Jsae82FUrtQ==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 597A117E10C0;
	Mon, 21 Dec 2026 13:11:52 +0100 (CET)
Message-ID: <3f102320-94a0-41b3-8269-28929a3aea0f@collabora.com>
Date: Mon, 21 Dec 2026 13:11:51 +0100
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/8] dt-bindings: serial: mediatek,uart: add mt6768
To: rva333@protonmail.com, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 Sean Wang <sean.wang@mediatek.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Radu Rendec <radu@rendec.net>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-serial@vger.kernel.org, linux-watchdog@vger.kernel.org
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-2-abc364a2447e@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261126-6768-init-v1-2-abc364a2447e@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 13:39, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add a compatible string for the mt6768 UART that is compatible with the
> mt6577.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

