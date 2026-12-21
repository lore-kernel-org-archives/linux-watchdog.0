Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855116;
	b=RUifNqH5A3r11zaWQCQIg4JvplM4otPHW4Ez+9IYel7ZBnpyOxJxB5+gIa2I5AVDj82i
	 Pq8NSXwEpV5USN1YrYXkBKe/41DDUQcEj4YAxzswkn2kRAp4IB3jydpSkbzbyTFB/8ITD
	 /4Epy/Orn8KpgLGiKnwJs+/QNb2cPl46671hxcHvmx/oDjSyV4FIqocAh99ucTnsgnvmT
	 X8Q5nwWhW42k8z2pp41OG2nt1iEDTqcEWXP2nQKvSlYLEUVsP9hm5wPTrF48c9w7+zaLM
	 vI2CjDuyEaIwQNqSLlo4Hi1RCQ2a/iT070eKh7gUSz2IEYnY6l/cYxK1fknu1o++3rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855116;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=hf0hr8PFgMtRB4k8v5HeI7qqro+8hlesWK6/GQlqTMY=;
	b=3mboHNR7k3vivwxArVtwSN/m/umrb5SoQh10hslnzIWyOXm+XRyRWI5buAkfkbO9xGOi
	 k0FSNrsjkMX+f6XyncWuqEQGQByFLk6hTOKtI+49CyahOo33q81DBKLtny+aW4jYZgTCf
	 b/Kcf5p72X1r/fmZ0Vf88fbgZs0EtuywlSrDHxM2mFaSfuTYvAplteQOmgw/GwHQbONDP
	 g7C/xJ0VFHvIknh45W5dX+TYhw17URXiKO1R87Kx2J0ce94v4G7yLwyuC/XaWBTk7y26R
	 aXqwP4rFAed1WLkxayfQopVtCXXz6q50s7ODGJOsxjVfIeAm+1XebiipQtq+rlomeng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZOTfDK5c;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45C3606A68E;
	Mon, 21 Dec 2026 12:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C45C3606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZOTfDK5c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797855114;
	bh=i1rjV0qB171lb7iZ8lUbCnAhqE/+czMDsEGVeKDlR94=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ZOTfDK5cXUea6ttxmkDjySNDeo9sCbc53pzm078cv2kz8SEXDjaWIZSrVEXpvzZzK
	 ywGav5n8jGr9I05jMXu6MU+rRRqLR4CGCNst4XorXQVfddjRTsjUoeQk8jbD/DNbzP
	 /0pM5L3U+8ldRG4Cqcc2Y6DCsLM20hp/yNApVX1AvEhtXf6t1lslVEw2yCMW4Mgn7W
	 +JPZJZ3w1saWtcXhXF6b6qMDbsdn9dRHq6zh+dhSmF2Fyo14+0eGn8L/bxHrju6BRP
	 G/B3PSfTdrAvoWwPTJAxR19Xf6MZ93zrKqdpUjO589t7FHDjleHnzfqq6tu6P1l4A+
	 DnCddFYu9YbzQ==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7CA1417E11EE;
	Mon, 21 Dec 2026 13:11:53 +0100 (CET)
Message-ID: <ce7739dc-dfac-4b6e-b6fc-e4a17029173f@collabora.com>
Date: Mon, 21 Dec 2026 13:11:52 +0100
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
Subject: Re: [PATCH 1/8] dt-bindings: arm: mediatek: add mt6768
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
 <20261126-6768-init-v1-1-abc364a2447e@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261126-6768-init-v1-1-abc364a2447e@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 13:39, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add Xiaomi Redmi Note 9 smartphone based on the MediaTek mt6768 SoC.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
