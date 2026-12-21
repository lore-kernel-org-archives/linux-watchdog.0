Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855114;
	b=ES6FQj2nfkXokqCmhGtXm795ElUuMyM99uIo4zKma9HOYVFnmrdlG5+72+QNWbqDnRDr
	 5sCfykCikvUclcW9eLW4H+WXBRFN3PaReFZHAalFNO4qIAHW8yridTgx+2cnm1GYX229n
	 Sz3jlUBLCkAQCWWEHAa1JcokYUJa/LsNWOHfWqonyV/lcpy8mFE5ji+K+M3uiysQ+c2vn
	 8MqHADR4Q5o3yE8Io3D6aoC4xUSmx/nst5KGsDbwb1ZdDtBOqce03Y17bmwSkO4pxZMr3
	 SiiLtI6Zy/BuksEIs26JPVY5Q2Sdtsqhc0Gp0ZW5nrIuyyVsJS2ij9bB9902zzh4Twg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855114;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=26dXcd+uGG/kSkSMiKrkcItztmDoz9O3UHJKpSXiTrA=;
	b=yiC4n21WSRU5d37QZzuK7ItX1LECdzHsVwbDAJADsGuDd6cS1Q6B2bseOM3gtE51wSXG
	 mPkLs5pCnX86aDk5dsrrLQAGo+S4jyC2BPBs/KkEJxjicLdj2ZCzG+ruk7D7iBi738hlY
	 8LC5IgIYDTpNxlE7xUDkcRJu4TYspdwLiP4YXVUEdye3h2kpV/ZTHrX+1eDKpvVdII6Th
	 6qfoikuknh9W9543Vyoa3Pizt5CaE7aIcuVgUs0+i8/ucJFF4urwVCZJg/seQDdMxqDh9
	 ga0md/Tv8rnBJ7q6Eccz0yOz0HK/oSWUX9db3tRBuJt9Y3F2pgF+KAxK4IeTRh4P5Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="plx/Jyns";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88111606A681;
	Mon, 21 Dec 2026 12:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88111606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=plx/Jyns
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797855112;
	bh=kOIL5iglQqx9FwHKm06S7A4RdUy0Og+wRX96Hw0E298=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=plx/JynsgeSHhIFg0TVbosyxdDPf50jVyVrL73FJwv/W3W5OtbvPyEKbAAWJi9NBx
	 9rhXFb4FqDSrMfrkf0fJwZOAS149htH83Y6binox6qDEd46QbxOCuoBpceRkKe8E7E
	 oQvaWYW6mefcxgUEYpEth3TVXRnClRs0Gexaan6sn/adu6GLw69Kxoy1mqV+z/rgJb
	 LCUOX27MnfodZKcsBxuO2TN5QadBb/R7Czg4CNUFkd/seLBy76jjurb3XfoQHQZ98W
	 1mMlwakj6FF1kkt+5uRHpuwEzOv6lIFL5QDw6YnazQ/LpCtaNss9LpFOaTdLXRaRok
	 BFZdTTxmtfUyA==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 19D0F17E101E;
	Mon, 21 Dec 2026 13:11:51 +0100 (CET)
Message-ID: <80623189-528b-4a5e-af9c-4c53f7cb1f71@collabora.com>
Date: Mon, 21 Dec 2026 13:11:50 +0100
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
Subject: Re: [PATCH 3/8] dt-bindings: watchdog: mediatek,mtk-wdt: add mt6768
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
 <20261126-6768-init-v1-3-abc364a2447e@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261126-6768-init-v1-3-abc364a2447e@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 13:39, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add a compatible string for the MT6768 watchdog and a binding header
> with its reset IDs.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

