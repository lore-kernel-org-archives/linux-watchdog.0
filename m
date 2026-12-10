Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903952;
	b=eM/FOLZGWdqP800mcU287jOeUiVSaIkgg12Mc9jo5Th38jvb3ent5uRoTxGcvMkaneqI
	 58PhYQYBcSxlC5zpV9VNbAgmQ3WhOtCGJcvcAaRQ4Jnyv9ni4Sp9tIN47oaBUN1MoE52b
	 JmTrCzmCW/sXF2MHLifI8/0q6NjBpFAz9lKbLi3B4iNeqQUMLfeaLADkOtwFYdfPPyJYE
	 Wc2TeNyDVtiyxyirS7iPLhT4+L2QfIOf+r15Dk/Ldb2LhtJy+AXsDtL8OUBFXrwezmcKZ
	 2ImPYs1sMMVvyTUzjhNs82ZaJlHiXtDJGGrpt54+L/ShjkM8EnT2dRSN11ovaTbHcXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903952;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ESmUkyMC2xGC7irn6WntvoFieFAG08aszBFZmfgAKwU=;
	b=BILsWYKO+eFKVVmneI9sNifYRquo7DBUvHS2wjTDU1LotTjiKmx4Xn6Ga7umWZIupUP4
	 0CjF2dGbFFiop6DgAioiOp78DRpDCmAt5PmiFkidBn29IPbgYeHWjv28mEAkgsN6Hm5im
	 h0arkmznRmFtJyRcr5bJ8kimgq6vQv+s1Yq+zJCaqlpN7MIRBCEgwQ+WV+Mnq36g6Gh1X
	 /Cz7KPRlhAlTo2jYFROGbq0y4MOEBGfLPhu4e67slGx0HNG4zqGAQs6tzSnUfG7jzi9wW
	 WFKKXk+3Ki0v+InXNl8HtoZcxEtVRFSMWpqwNY2RGsROjAlJJtpIYRDIZtHo4EmARgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8OpE2gR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BB4606A325;
	Thu, 10 Dec 2026 11:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8OpE2gR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB5351F00A15;
	Thu, 10 Dec 2026 11:59:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903952;
	bh=ESmUkyMC2xGC7irn6WntvoFieFAG08aszBFZmfgAKwU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y8OpE2gRi9Fl9tUCQDr1QkorH65hUtyraszbSEOVEn5p29kLQFl59XUFAD8J1yMA3
	 8o/HvDuQWp7StQ0By0oPRr30BtDO1oL2CAK6ogBbA+TipxXYUQZGenIK1tVqCMvdl4
	 cc/kVbTy0DX5pZs6Ipzq9eWaK3VpqdbyX1BdVoXLFKj8Dgj0Kxwcb99uvDqimJuG2B
	 DiXWoEn+9syQe2WkhXVL4EFi+aYJJoFN+IaDEoapaRNjhl87/jh0zk05C8j8rDwW9W
	 SH1PciQI1ybkpq5FLiehtzisX5fNQJmXXHgBPFXkxpU7IwS6PAz76La4a5X5FNlyvW
	 Cpgdy00ZntmAA==
Message-ID: <sashiko-outbox-260961@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: watchdog: mstar,msc313e-wdt: add
 the M7642
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210115236.7-2-emfox@debian.org>
References: <20261210115236.7-1-emfox@debian.org>
 <20261210115236.7-2-emfox@debian.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 11:59:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: watchdog: mstar,m7642-wdt missing
  mstar,msc313e-wdt fallback
--

commit bb2555305d75290d0272f29f4a335295f8a9ea91
Author: Emfox Zhou <emfox@debian.org>

dt-bindings: watchdog: mstar,msc313e-wdt: add the M7642

This commit adds the mstar,m7642-wdt compatible string to the MStar
MSC313e watchdog binding schema.

> diff --git a/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt=
.yaml b/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml
> index 33794711c5945..67509adb8c2de 100644
> --- a/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml
> +++ b/Documentation/devicetree/bindings/watchdog/mstar,msc313e-wdt.yaml
> @@ -17,6 +17,7 @@ properties:
>    compatible:
>      enum:
>        - mstar,msc313e-wdt
> +      - mstar,m7642-wdt

[Severity: Medium]
Should mstar,m7642-wdt use mstar,msc313e-wdt as a fallback compatible
instead of being a standalone enum entry?

Since the M7642 watchdog uses the same register block as the MSC313e,
writing-bindings.rst expects a fallback compatible.  Keeping it as a
standalone enum rejects device trees using the fallback pair and
prevents older kernels from matching without a redundant driver entry.

Using oneOf with const: mstar,msc313e-wdt and an items list of
mstar,m7642-wdt followed by mstar,msc313e-wdt would allow the fallback
pair while staying compatible with existing device trees.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210115236.7-1-=
emfox@debian.org?part=3D1
