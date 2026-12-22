Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937000;
	b=FOmkKj1h0qzEiKKmkWsrnTdbMeHdEt2NlWCxipY0YCNwDBkdao8MSbn95j6hlJE25fOr
	 eG6x32yQ8dsomPRn7fseLE0NnTGCCNZ85VLwF234vr747HXeWl875N210aU1E/DuFsQiA
	 O0lxs69qbTcVEnBClAr3edgE6+V9HF1ixIrxdwyV1T0cfz7ceBZkKgApI6aV9JHYUmAaO
	 jPwdE6pGV0iW99zwvlPqmiBa3eyncvUO95GRIrhRHDIbNCaDdgii9UT3SL7aC8li56Ssp
	 TJ8aN9SZF8JEye1fPr3mtZ3tDgNkrhb9lXZPbmd5NMAYRZZf0HaoiivIMT5qBtpyeYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937000;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=J6eWdjLyczqSfpoqs2Q4d79JQZfLy21WFSkOZgviMyo=;
	b=1n7T6oO6mnrDygC/tJmPZTp88QESvXsTMrewz+3NX0whVnH+yJS3D4aWeE9XQYVctd2/
	 lmARdhqxAvM1sVDoKvJGeORojVji26E0NdKPw35jzyAstr8AfOUAGFpMeySMUUGTkZsCU
	 SO/ZXIU0uUciGsXNaBsEVWKsvGA+A5yjU0yIy4WX9s4jBIGP8uqRVnWhFkWBL9JjvIRoV
	 9zhN9p3kFIaimWtp0/MTH8/rQkNakI5GtfCCfxfg2hNtDyHLS8sLpgJNXMX96Op2VWa+g
	 EUaK6CgyBamZuHicv2XzQJC10SfPOPSXbM5s7fHxketVIPdEkE+4ND9mn8+4GeBRIvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VwTq/Dct";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A61A0606A692;
	Tue, 22 Dec 2026 10:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VwTq/Dct
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2D1B1F008B3;
	Tue, 22 Dec 2026 10:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937000;
	bh=J6eWdjLyczqSfpoqs2Q4d79JQZfLy21WFSkOZgviMyo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VwTq/DcteV3k2eNRVaYcUTCcvwwsURSQj2MQ6Z7xAej4i0BufDBdD6TncS01tKEvC
	 bLjasDnZiaGafvIedLKKrzMNGaWK94CaCHDaCJO6RwAr9va1obK9G3B/QA8HL2Ck8q
	 NevIhdK0tNoEW7PWpKE3W6B7in+54SZm+Oldqiv5GNgpzNG1X1CNu/jNGC+ZYdZ8KK
	 gTwhvqOJ+PEO718c+MWlMQggJn3w+x2nFC095N3QPxg5LlYXpck5MmkeGLe+AQS/vJ
	 HPej0qUDEqKO0yYDRM6aJdnrtd3Qx2jvWkRL9b5sDVgidy+JtRl7mVyGzRbhS7IHs/
	 SYunRXL5Mj5qA==
Date: Tue, 22 Dec 2026 11:56:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Rob Herring <robh@kernel.org>, linux-mediatek@lists.infradead.org, 
	Thomas Gleixner <tglx@kernel.org>, Sean Wang <sean.wang@mediatek.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, linux-kernel@vger.kernel.org, 
	Matthias Brugger <matthias.bgg@gmail.com>
Subject: Re: [PATCH 4/6] dt-bindings: timer: mediatek,timer: add MT6835
 system timer
Message-ID: <20261222-formidable-furious-carp-db4bbc@quoll>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
 <20261218-b4-mt6835-minimal-v1-4-3020a777e8e6@gmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-b4-mt6835-minimal-v1-4-3020a777e8e6@gmail.com>


On Fri, 18 Dec 2026 00:02:10 -0500, Haipeng Lin wrote:
> The MediaTek MT6835 system timer (SYST) is compatible with
> mediatek,mt6765-timer.
> 
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---
>  Documentation/devicetree/bindings/timer/mediatek,timer.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




