Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937000;
	b=OjcEx3iBaWNpskXesI0W8AOm6ruz7RTjIa5TAcUXDm1TZYJCBs/KghBN9/YOwCM+QQgJ
	 XHbp1r9i+MKErFNtY12X2LR6cHAmJ9y2C2o7PaP6RuRRL1gqK1ywoPVtsGFJEm8Cfb8I8
	 mHQYXngY57KlqLwloDqhudndDhUadd4nUlDXv4y2XX1VBFo5EGPChHMifQbQsnLZ6KoUv
	 DKRP2NKcY2zp60J4dWCLkL6zFtWBbkawDcm/PDdWo4fPxOAAd+H8ySD1S7rkbKA4nZuX9
	 7kPQ7Dm2XmbnzlMmEDxfq5lBbMavp9dFtK7v7X4J+q/dmq0Lis8zuj0YpfGejWxVrdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937000;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WDImnI8wevtj1jPqDI/ckgR1RGuN8e86nFFEmqw+rZI=;
	b=Q5GUaANIEDzSwJKElTCXDuzqUGdZI4aKcyX3DUU9ZsLkhcjSqm3c1cyV927NZoNxdRMM
	 jTELFfSQnYK32PBkT+YuDFcah4JZyPnrivA94P9iyFSN9LM0N/FLoq0b82fUa/E4Xoj7y
	 9V7YghziefGJfsOmJL/YoBisPN9RMn43TWQWmsB29/apDyobZUdxpliFMWUe+yJU43Opb
	 5o53xNlAcaKkWxgXulgMK1/ifDQcItGtnilj2nup7nSYfVFDhO+S+Ynv6iy6xsc9DvMC5
	 VI86dWZTdgjL1uy4HUenufvNIwODBoigVTvOLOsq1weAP90z2NkunsHAgKnyvf/OtLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RHK6LxEX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA40606A33D;
	Tue, 22 Dec 2026 10:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RHK6LxEX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE72D1F000DD;
	Tue, 22 Dec 2026 10:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937000;
	bh=WDImnI8wevtj1jPqDI/ckgR1RGuN8e86nFFEmqw+rZI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RHK6LxEXiLnCA0FlampuMrUL3RmLGFLWPQsSzrs1vnuG+0LOKUE1cVAUtl4oUxVVG
	 VJXU2nE3aWLs1GIYtzK/X9lCLckxj9DoOo7C0iP6ddINPOwGOAif1vZoSd26g1dVej
	 NIjszoAfdsic9xMNMDsraLtSb/T8j0VIrmeQdMbDa9CDvZcn+83udvM9j3s/IoqTNJ
	 fZv/xVo6+TKm7WFKQuHEcKEp2vTO4J8l3t3clGEwik/cxYAgsV71+Lfu6scbs3e9cd
	 yDf7RuQaNhLPTeJGtEUfnP2v/TZ43P3ZBz/gVODbzk46jB0K+L6ZbDdnirpGZTI5IT
	 fpPdNC2KieZVA==
Date: Tue, 22 Dec 2026 11:56:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, devicetree@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org, 
	Conor Dooley <conor+dt@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Thomas Gleixner <tglx@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	Guenter Roeck <linux@roeck-us.net>
Subject: Re: [PATCH 1/6] dt-bindings: arm: mediatek: add Motorola Moto Pad
 2026 (sycamore)
Message-ID: <20261222-unnatural-exceptional-mustang-cc098b@quoll>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com>
 <20261218-b4-mt6835-minimal-v1-1-3020a777e8e6@gmail.com>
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
In-Reply-To: <20261218-b4-mt6835-minimal-v1-1-3020a777e8e6@gmail.com>


On Fri, 18 Dec 2026 00:02:07 -0500, Haipeng Lin wrote:
> Add devicetree binding for the Motorola Moto Pad 2026 (XT2575),
> a MediaTek MT6835 tablet manufactured by Lenovo under the codename
> "sycamore".
> 
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




