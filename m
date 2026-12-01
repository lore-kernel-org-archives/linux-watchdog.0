Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104789;
	b=j8B0nQzE1MKr3kNKW14AdX2Qld7hM6/KcTcQ+YkcIqM97bLZv9F7pVzl6+/IfLnU5P1Y
	 rcmHLHep0MRdbohaUj43pBF3J2afqWA/xk6uINwrevkZtGt3KjqKh8S3MeCR5VTcV0WTH
	 Y+8P17ufxKShkKSIYWkva3ktRi3WL8FsxJMNh+Ms9nH5bRLcxNojPUYJoS1Z9AcJFGFH+
	 Wj7Gl6Xme89DNWHBVJrd6+ohYD1HZm4NwdqtgYtDGvdkKCuIisW8j05KrYQVkj3VQXkpx
	 WBpTAJHXhYwDZ+tkqaekAKiHpS+XSZV3wcTVNAEEVGT7rWzipZgntrSvwX98QtlPp1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104789;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=REmvgGMg6D+Gj5tauBzE5U5NnQDr0h1EEff5mftOOQg=;
	b=DdMfPtBqL1uOb92DgiRxefYfRPWxmPRVJQk6dPbA4y/Kq6wDWg4K8uxRjPAWiEKxomu8
	 30+Ovkhgvd4UsoDJOngG8yDPUvNg5K9uTN8N1KpgnuRl/Cw5dLQgIQP3ZWqNFvUfVagHj
	 7gh8AjQqkFEiKta0YxFmscEaFAaA4kvcUW9oQyAWd51vCyC6xutmFRY35Xy0SKVPp/YUC
	 e2RtsagLRYpAytKIyBLWON7ZbphSe5DM5Cg963lbt1wBtM+cilx9yL3Du5etzcB7ryK89
	 v7hdgs9ZqF7M3UdEeMZAnw58ldqqYut9URJfoyikoGLd7nxDZ8QoOk2LQhFjEzOfmnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQZFpGZK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 275D2606A31A;
	Tue,  1 Dec 2026 05:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQZFpGZK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A3AF1F00893;
	Tue,  1 Dec 2026 05:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796104789;
	bh=REmvgGMg6D+Gj5tauBzE5U5NnQDr0h1EEff5mftOOQg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mQZFpGZKooUrX8Cs0p5X2C5/OrHtJZAb8FNuXFRgTkjOKEBvwDeVmxtwYq5sO7sUA
	 N88mGat0xHxRhon/In+l+evDxO2oRnsC1eMhpAj1oWeqWwK4n+EIXL/uUv/QclgMZ3
	 Gl+csyISmZbRQsL96ozxAhWAavUR+hmuS7Ei49iLp8yEYDLz5RjO0E6VmHr8STiMGR
	 ryG/clFoM97uqpjyhIA+CwV0UPGyf9x4vWGmYjvS7yJFcnGsrsftt9TRAIKtG1VhYp
	 UFjzBkc3CxDEZbVlnmgqbF8sJAfK8XASQlTLjC6f7rV+M4BWhYHrW625eFhnX5658U
	 ZXnsTjTgPom7Q==
Date: Tue, 1 Dec 2026 06:59:45 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>, Marek =?utf-8?B?QmVow7pu?= <kabel@kernel.org>, 
	Tzung-Bi Shih <tzungbi@kernel.org>, Marc Zyngier <maz@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: watchdog: maxim,max63xx: Add
 wdi-gpios
Message-ID: <20261201-heavenly-vivacious-coucal-e9efb4@quoll>
References: <20261124050118.87944-1-pepe.schlehofer@gmail.com>
 <20261124050118.87944-2-pepe.schlehofer@gmail.com>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261124050118.87944-2-pepe.schlehofer@gmail.com>

On Tue, Nov 24, 2026 at 06:01:16AM +0100, Josef Schlehofer wrote:
> From: Pali Roh=C3=A1r <pali@kernel.org>
>=20
> On some boards only the SET pins of the watchdog are mapped to the
> register, and its WDI (watchdog input) pin is connected to a GPIO. The
> CZ.NIC Turris 1.x routers are wired this way.
>=20
> Add an optional wdi-gpios property for that GPIO.
>=20
> Signed-off-by: Pali Roh=C3=A1r <pali@kernel.org>
> [pepe.schlehofer@gmail.com: rename gpios to wdi-gpios, reword the descrip=
tion]
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> ---

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

