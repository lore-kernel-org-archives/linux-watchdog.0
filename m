Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855111;
	b=dOrNQD5YRWWI1606dG2uP/9/Cj5TelzMmOxfVly6P+B0NISod+FSxtD2Glfraj+KGrdb
	 tM48aCh2HkKl35O3iLz4QW4Q6KVqk/vUYx1fqUo2YSiIS2efdnQ4joqhZwTKwREmDBofx
	 B4lo5+sJEexltT3vybvCSKOH2cHADxeR7Gg8+Rw7bJHwBSnzXdo0MQqCan8csF00AwvLr
	 AVf9i9OB5oE9vxRTqcKHr6evdzO78ZcM6ivh4YkONCFDfvj0WJVXXbEVNj4xjWmHFJd87
	 mEq5wyYut8JC2sLXpemsg3H7xIfuzwe7boH2Jri7N3E/9Fn8/a2d4iL0CDqkO1mGPBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855111;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=5nBe+UGchuWcfDesk7J3twW8+zSzgfJIhEDRDhOHBdg=;
	b=quh4i5VwQIMdVGtNyd7v19N/lFD7yRe/I/xfuRqwpfC5tx+WLrm6jA6q4fI/RjsQEneA
	 YCkXHMtHWG8EWuQ4O3zM6Sx9/ga5yMWOXIXwEyTs004LflUbJdM9s3GaQozWtUkTeGI0I
	 Gl7aborWrKUBMvFKKywFegK7WzR4VTiTBQmpYaHB+8ro8oPOVACR60NgGXlvuoAJO894Q
	 qIjcSpwOLXMeiXiPtHGOkfN9t+XJ8E8WU/q1H4eZHKI6QkPTXtF70ylx9moUwnL4LTT8r
	 WBk+3T8BFMzxc9Ar1sBdekDN4z+n5TG+FSsigjRjajWEC7cCpPMchPWUe6DQ4HF3sjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="HIK/LmDu";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D47606A332;
	Mon, 21 Dec 2026 12:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39D47606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HIK/LmDu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797855109;
	bh=2Zc+ztpqdvvegO3Yk7oZWx+OzNlLFl5t9M78ASGhNw0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=HIK/LmDu/YeJF9DOEjgV0owXALuyFOyeqxfga/twrZOuvwiW+t0ALswTfypjMkXwu
	 ZWKDhOFc1KW5FhWYReeG7EbyKkpvYp21/z1feAYtSPrYqDs2zg7NcI019PwBU0FDNc
	 DIeGhk/U7kIaxTFKOUWPyfbZN6Zo6GoYXp6dSAPDBgPh0Tuu6JgYotBsNtoXzMgXW7
	 f2t6Isa8LMOqHvofOLOCJSdW7BqqPHf9t9LKBaq8ATDtb81yMEKP6v9yCg4vrdyeMz
	 HqvgH6mVZnXZpiQqJ+5j5GEi/S0CG4fF/eM0d3JDIUVesW2fzjMqTzQ1Czbw7BZSx2
	 /dZl2lkIthRTQ==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E290517E034F;
	Mon, 21 Dec 2026 13:11:48 +0100 (CET)
Message-ID: <ea9e87e4-624f-4f4c-9fc3-783fbc9577eb@collabora.com>
Date: Mon, 21 Dec 2026 13:11:48 +0100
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
Subject: Re: [PATCH 5/8] dt-bindings: interrupt-controller:
 mediatek,mt6577-sysirq: add mt6768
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
 <20261126-6768-init-v1-5-abc364a2447e@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261126-6768-init-v1-5-abc364a2447e@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 13:39, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add a compatible string for the mt6768 sysirq that is compatible with
> the mt6577.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

