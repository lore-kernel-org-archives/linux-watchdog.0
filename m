Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855111;
	b=YiNNmNFiVDTQXZQMDfM77ugjFjTpUDD1fToebbAT4XcKrZXww6dB4z/M/MRzG0CC/NYg
	 RaqL87L+LpMFa9swl7YQs6C2KSqzjJSbGfhpE+t1GI+bMyp1o9t8qmXAdPNSDZquo/xxv
	 9IBuLAxnb/BpcZvrrZ2fi+Z4TZ1E2DvFOO7ocYusNYxMsZ5EV2Bsh55l9WddSRNJNRKtv
	 WUgOyjO5RfNPBoq/a2pGM8fUFjyBBlpQkgkBuUaa2TsIQf7qpPSmeu1idiW1H8b2gdKoz
	 fKjmTysln0lXPXMrmxcSACOIgNpcRLnrF49/De3u/Nu0bwyXGp7a2EOC2DPj/GLHiLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855111;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=w03dhdUwJy7tEuYDSGaHWP/5sd+6Gglb4FWdBglI4f8=;
	b=olQ5ORnN6dBOWLDiK48vGX1Vo3MuDoD4giZZZffywFXQDPqktwSqBZAZPPap0Vxqh8hq
	 lIXwvN1hOMUddgFijNh9GuSnrm8hAckqw4M5x3iPjsRWpgShj+I3m31L+EC7BqWiFEaag
	 YRX5fR88GiZ7tPdL8LG8/7subuKBsXpriE/F1/qmTANGc2Ym3Il2RAr48iwX88sMUY4rL
	 KGYGWjFQAzo/L8sMTBko2obJdfyIQGtki4BOFVr+M+gjntdLxoR0BozP9hhKi9OZm+cr+
	 EJjeFX5MwPFrGX/+QpIRISfgmUFS/g2PGkjG59iEFajjPEVyrPKoWsYP8zDeHcyDJQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=aLOkebO2;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A50606A31A;
	Mon, 21 Dec 2026 12:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99A50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=aLOkebO2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797855108;
	bh=Im+xclHM+a4Tl3CzlHX58LXzIoV+4wbXw+QdQ6clB0I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=aLOkebO2ogJZBjUcxTvjFKIz3jwxJgelkQdFux8wjwIarHJqg/P06UgxnC+Jp3twn
	 gz4cZ6YUkkjs0FkoVNe4KG8iDWDvXdPxv+4uZAaPQgqVWxkNIC/bv1ofaJGLJGvByB
	 TBMVmyNLX4oVZsVMhiHyjFvnY3VH5QxJULwUxif+MB+d8ckk8WFpsDodwMMGDzTZiE
	 YjPudaftMddmmS+K1qNNLJ9goF3AkTJyQHgFrgOo7iehfq/uRK4I6gqlD4dc0rh4hG
	 mHwuC8vVMItjdGLQo37ctZ83zdocRQirFu45e7mCjnKKHEzIZJi0omr3uupffQn4H+
	 bha9VbIXvrpnA==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id D0D2E17E0311;
	Mon, 21 Dec 2026 13:11:47 +0100 (CET)
Message-ID: <c7fb410c-06b7-434f-8823-ff429f0d080d@collabora.com>
Date: Mon, 21 Dec 2026 13:11:47 +0100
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
Subject: Re: [PATCH 6/8] watchdog: mediatek: add mt6768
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
 <20261126-6768-init-v1-6-abc364a2447e@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261126-6768-init-v1-6-abc364a2447e@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 13:39, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add support for mt6768 watchdog, which provides 12 software resets.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

This commit and the watchdog bindings should go in a separate series.
Please split.

Anyway, for the code:

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

Cheers,
Angelo
