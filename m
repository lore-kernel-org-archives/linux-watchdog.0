Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665270;
	b=XRxiAr5lzGxveNCSTPzCEq2zfrnS3jBNIdm4ppdK1AslYc18JnXbTvsa1QS3LEq5aIlG
	 wfWbrxht+ZYCBfWKBKw4Sq/DS9EKsZ91o/5NVA2HxnyQs6kdult9Q4yDzm8DVEphzv+Hk
	 RPH9EGvXqBgkdbotSfjwKbumTVDJARoAhqh61TND36exVcbbfPM/dnWFZMm65FzUNQrcn
	 xd0KYhTjsQl5xV3KAnp0ZEUiE7ymmDvSKduUZkayu3BjCEPACIPfaPyRtZttxu+EBgFqq
	 MnlBYTkQaCSmQQCP7/oOm6FMHsipFPtvZrDp4ejj5rsiV8I7aEnaw4mME1x8VRCOfPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665270;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xNzrrYEFS/3Ao1GQpF4EZIq1LaytqHEammu2DXnnfMs=;
	b=mtinwDHvAGkaipkQS4DAT3I7knIroDn1EDr56pznqH9iaaWSK+P4V24e20pmVktOCNqy
	 bnvjA/x2/zRM1WBFt0VbKpG34I3eFaTpEz1+LyyChZq6BBt/eeO/jJ/AAqu7wD/VXGNDW
	 nx+Dr95YYh4db2xCWf7YFBsaC0QKUtMDV6HOU+/3OjC2AUjI1D2Zs0vcNluZcOg+Wr36x
	 2nD4A8J/kWxI43Q1/yW5kzMBi8kyJCcmgtUozN/Fbb13aCp/+mkblytsZQRMH1MBgdGQm
	 PLJTKMw7G2bQlem/4M5EvfDsiUKY8+R73ucfk3BHwwsVe+X9cY6CLD9eE48dIu+scxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBZz84kp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA92606A32F;
	Mon,  7 Dec 2026 17:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBZz84kp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C35D91F00936;
	Mon,  7 Dec 2026 17:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665270;
	bh=xNzrrYEFS/3Ao1GQpF4EZIq1LaytqHEammu2DXnnfMs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TBZz84kphYkOHBdbabZM12ws0PdddUV8dTJhYF61kPA3iPQbR+AyN7Ai8e30Gi+BH
	 Pr9AeedGeXy/QpGC1CIKG7pezcyKIkZT7dz0YPhWgyELowp6B0H8fzJNPohwrm2I3x
	 275bBGiMzL4swSED0QDMjdyvmYwBKUGGjr0ikmS4QfO9/LXHg65sFtck6B3YTVj+cd
	 aYTaXtGNFXA7D9NsXBPsiLeAqVGgEcEXYZ27R/Ig9/B+tmR+foYG/qVHrkMpRxVSLn
	 wXLyRHR6ovAVG8aXyCAA1WpvnyZLrU7cDqn7OALfB7ocZONGrr5hT2jwxmY+dEoOYe
	 S1J5NLEt768rw==
Date: Mon, 7 Dec 2026 11:41:07 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Guenter Roeck <linux@roeck-us.net>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-mediatek@lists.infradead.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Radu Rendec <radu@rendec.net>, devicetree@vger.kernel.org,
	Jiri Slaby <jirislaby@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	linux-serial@vger.kernel.org,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-watchdog@vger.kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-arm-kernel@lists.infradead.org,
	Thomas Gleixner <tglx@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 3/8] dt-bindings: watchdog: mediatek,mtk-wdt: add mt6768
Message-ID: <179666526762.1403197.16372919451205989306.robh@kernel.org>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <20261126-6768-init-v1-3-abc364a2447e@protonmail.com>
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
In-Reply-To: <20261126-6768-init-v1-3-abc364a2447e@protonmail.com>


On Thu, 26 Nov 2026 14:39:56 +0200, Roman Vivchar wrote:
> Add a compatible string for the MT6768 watchdog and a binding header
> with its reset IDs.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  .../bindings/watchdog/mediatek,mtk-wdt.yaml           |  1 +
>  include/dt-bindings/reset/mediatek,mt6768-wdt.h       | 19 +++++++++++++++++++
>  2 files changed, 20 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

