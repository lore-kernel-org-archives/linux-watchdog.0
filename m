Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665239;
	b=CzEsTFDyY76WSzd5350QfdbWLHih2R41CyxJzBRb//CO17mElAOU5rgMh5sXyKHgWsUE
	 MUiqRP9wlk0VOGiaS5MeZWRnsjvh5l6G1AgqXZ7iPTYS+8mWJ1N+ZgZH2Vs/qSvj+Glv5
	 j2DQrsuBBScdTgwzrQrugBqQH4UYMXQa9vU5X2WKuTXLnOBpLGyWLdMS0Ojr9lv3RfAE5
	 kOD+ewrVbCd6+mTuzrEtActpGGsvlmKgOy0vcu5YaUKHzwBGU/CdbjpoRt9x/FMIFoiQn
	 foxAgIWftT6R0K5vSNXSxVAWdCgU23AYFKK+YkJqeB/qUvtiCP1QydvaL1PauEGO3Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665239;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t0mB+xZn1QovRJITDInLvsy42QVtQvw7BiS/flU+OnU=;
	b=ghDfkCtTnwtMYmuMus0hqfBzZOb/xkqSxUR9MBOiA35xyUYwoytakMmDpmLBlNy56fGz
	 km2csR0jVMRkpNt/ir+EHaB8MQUq9EUv8EIKtxf89ZBo2VXqAaL42eLPyN1yfJk9Mw3N5
	 d0z78y5eQ/fA+Qm1GQjutvn4Ri35OdhNra9RCtubWVY2LnL3pYSVEB1OmEOQUxJHZAINl
	 GGp90Oto+KabwfQzvl5tgeRk/jsaEWHmQJzClmLMh38KFOtBd1uy2ZVmOzxUIu7RNhOHm
	 BQjONJLww9KIR+gC01+LcSwIkgT/i3umcfBpGK4uAU3EPS2FOroy0wrxI8w337mAoaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LdPJl9aM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2457A606A31D;
	Mon,  7 Dec 2026 17:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LdPJl9aM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 778411F00A04;
	Mon,  7 Dec 2026 17:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665238;
	bh=t0mB+xZn1QovRJITDInLvsy42QVtQvw7BiS/flU+OnU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LdPJl9aMszij52di4qVeWpUy9Z9WyX4wdnTqvFYQTdFtajAnrX/2ze93UX7fVZfMp
	 V0fiAcYqyQSVvu561wJ9QkcQ6yBPyz8ZH9nUXGnxlbNPtdtOQagLIrjQikNJu8Jyzq
	 3p9nmF6Ar1kT0IYhJ/JY+KsQ5uH3cXcG6c5asQgS3e8yw0ECxs9TmnPFt/Ke0+Q/rd
	 h7CT3E54heiS95B5bu0O0G1aYJEjRwBmnFXFDFnuT6+zsFqNAMH9hnrTolTMhrwgpQ
	 aDBV6YrExDYmFrikBqQdZyH8572zpt5OS3fgqGLLgxFrums1vKFcZU9BSXzhfg5ZrE
	 gPpH8i0Dnn/Lg==
Date: Mon, 7 Dec 2026 11:40:36 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: linux-kernel@vger.kernel.org,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Sean Wang <sean.wang@mediatek.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-arm-kernel@lists.infradead.org,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	devicetree@vger.kernel.org, linux-watchdog@vger.kernel.org,
	Radu Rendec <radu@rendec.net>, Jiri Slaby <jirislaby@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, linux-serial@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 1/8] dt-bindings: arm: mediatek: add mt6768
Message-ID: <179666523641.1402227.3317132354234137048.robh@kernel.org>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-1-abc364a2447e@protonmail.com>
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
In-Reply-To: <20261126-6768-init-v1-1-abc364a2447e@protonmail.com>


On Thu, 26 Nov 2026 14:39:54 +0200, Roman Vivchar wrote:
> Add Xiaomi Redmi Note 9 smartphone based on the MediaTek mt6768 SoC.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

