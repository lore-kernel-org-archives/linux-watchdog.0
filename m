Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367172;
	b=icnQZj45iraFVjAna6xx2FCcIq+lYRD95Gjjo9QCcRrdM3i5sSt7IrOaPznBhXTAVLpJ
	 3Ub6WEgbr+8j3J5Pja4J+hS0llTbIc1HydMzzrIOfKI6HBCe9OeCDe+FWY3bBHm/4tDBK
	 qiDxu5Afm1GUmJycbDllICUalww6VMuHDQ7wGFvUgDjLcm0PLRluAoAxhDSJ4Q5G1esm0
	 e3GUtsntr1hpAMViD+qs1KgpyE+gG0D1zidH+QnPCLGT/tSY6TptPCaz3Dnah5hHsuqF9
	 U8CUtCxfP/Te/4/OaJAKyxleeZct3niMcalICJHLPnUe4tLsx3kVT+7fVbCBEofNHeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367172;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=F9Fu3jxLQFX04OZ6cPMI7et0vgFzeopoznRHzIleAfc=;
	b=q3PT7hNfpE8spU3mI1rOkN0GKjEPBZQneDMbIXnknEcabnptSfdf3qrjns8Z0pVpnxtb
	 crJpYEREdSP0+Wrc+Mv0MhYUD7m0Fgour5N8dxf24ainZZRg32U7LGjVcprsZvffoRqoz
	 rx3bxTJ+XOhWqiYLT59xh44cT0cYlWCOaXZ3A/XtDm+aBlszA1H72dgjdZPFCdf7350nZ
	 Dx0HhEVNdxGdrHRHUd50fptYSqvKhdHaHXvn1L58T2jusrXERut+7Pw9lqXBNxKJWbn4k
	 17YFjdZuEddvmvCfg7teHcIXyVx2yckqxNXbmyksFSGq7LLjtKFTFhBsN2b/ikz+PqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpyA9fCL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F240606A31F;
	Tue, 15 Dec 2026 20:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpyA9fCL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8510C1F01564;
	Tue, 15 Dec 2026 20:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367171;
	bh=F9Fu3jxLQFX04OZ6cPMI7et0vgFzeopoznRHzIleAfc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FpyA9fCLTVrWgWDWMYTz4NtN2noHtQ9ClafaCo6/vmPaLe8QyRwIaYQSswhWL6cWI
	 /PvD89dzEgLQl4Jvh8Ch6CJtF3VxYS5DjrgSVX96fsw63ffpnU4Mc/KbzoDMQZMCk1
	 xhNpO/3JyeBfL50H8trTxPLwX24/YdDLcjn/E18FAPXW6sY6G7rNWW3V99e36HyAqP
	 EjSy7t5JSkCXU3Tbu++BbYHUueL7L7GNPUhJBWch//SY9qfOS2X/wFJoSZfOvr/WUu
	 YthjEM4BcSKEkK1rVpvBcVcsn4yvrpIx3x1HRdGQky2uld4HYOIgkkZ8Kt/XWKpJKJ
	 +DbeWiMwIulRA==
Date: Tue, 15 Dec 2026 14:39:29 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Henry Qin <henry.qin@starfivetech.com>
Cc: linux-kernel@vger.kernel.org, Guenter Roeck <linux@roeck-us.net>,
	Ziv Xu <ziv.xu@starfivetech.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org, linux-watchdog@vger.kernel.org,
	Xingyu Wu <xingyu.wu@starfivetech.com>
Subject: Re: [PATCH 1/3] dt-bindings: watchdog: starfive,jh7100-wdt: Remove
 jh8100
Message-ID: <179736716852.1261646.4037660739770095305.robh@kernel.org>
References: <20261204135336.632-1-henry.qin@starfivetech.com>
 <20261204135336.632-2-henry.qin@starfivetech.com>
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
In-Reply-To: <20261204135336.632-2-henry.qin@starfivetech.com>


On Fri, 04 Dec 2026 13:53:34 +0000, Henry Qin wrote:
> There is no JH8100 hardware available, no device tree uses
> "starfive,jh8100-wdt" and the driver has no match entry for it.
> Remove the compatible together with the single reset variant that was
> only added for it.
> 
> Signed-off-by: Henry Qin <henry.qin@starfivetech.com>
> ---
>  .../watchdog/starfive,jh7100-wdt.yaml         | 34 ++++---------------
>  1 file changed, 6 insertions(+), 28 deletions(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

