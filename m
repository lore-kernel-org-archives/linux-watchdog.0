Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240202;
	b=5te6vQb4go2EmOWQCZVRTmE1i/amdTwHAOh6cuLI8XUzzKl0dorVMVb4VROspMxwvQaD
	 P7RZ35yGr2kn9nV/mqmz7z0iznePof3LcRw87N+oYbMzEjn8JLCZ04PyE6K4lHl/dJVHm
	 Mh/umT4XHm2Ns2JgSjb9jZITDk22WiM/oAWR85VaOYipOC167msfnvdKfLuWQ2rBSvJtr
	 N6H/H8L7T0IGUnJQNlf1iQTv4XfRc1G5Ly+JWixZBwBeLOKHQqVV51x2rFM6WK2t0RuHQ
	 nARwFhqIFRQ+tJe5mi+RbFRFa8KCZK843/rks+RrIS4dd3ODLmusE6a/vW/gXw/SkTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240202;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=M2VNBhg8gdcXhW0LXtHqaBKHBoyA9j3MbfsNEyQq8P4=;
	b=ahl70k9PC6p83UwvOjaUA1yW3LWwJN8yTFbaonPlZOVqgaL8LygnLDDFWHJiKYK8qrEx
	 iQjVONJhsbR3dC4vhsn2hRMJK/93/LBD894b9VdQxS9xKpCJvXQk9+108tPyU4oQL2emS
	 i0fG2ck/edSsuZZHQXygg6Dk7SX87P46So5j63Qsvvkhsh76TJpjaP66+c5oueexXL7ms
	 CLngh2S68lenX/BmAu8JdwRESE4h4LpZJ/we0qHTv618T2gCeCg0Vt3erv3iJ6IDDq5GM
	 /SByhembxFVVJG0QtZMd9AG2I8rsLe4JXRot7fIhdviQ/ZfCm8Mu2RRd5pAfQwFXpgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epXjgKnX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38B9606A31D;
	Mon, 14 Dec 2026 09:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epXjgKnX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F6C91F00936;
	Mon, 14 Dec 2026 09:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240202;
	bh=M2VNBhg8gdcXhW0LXtHqaBKHBoyA9j3MbfsNEyQq8P4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=epXjgKnXOJ2a4+7xsDhZRB63/U4JQLKChEGrN7n0pTgD4aSfTVCrXOj0IYaxhHDcG
	 NwF32T74kJd9WRaknYiy4QtcWT0tsHZcnW9fW/1xk94RKSFtuk6GoN0oKUfZoIRN1C
	 0oQVRndNa/dzadQDhxFsRIKsYMe7RTQZG7lFWdSnqDG4eMX26y0cLi8q2YH4cPJIyB
	 Hy0mg/LAKE272js4+TSa3N3i6seKYOpLagggoXdFbpXmWy5u66mKU6qDZCzr9JE9Ya
	 5BAihxDz5lR+5z3HOyML3Rjuco6no7aBD3alJtTv8GboAr2j4qVPCe1XISDLglQy0J
	 Ti14JpT3UkY2g==
Date: Mon, 14 Dec 2026 10:23:18 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Emfox Zhou <emfox@debian.org>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Guenter Roeck <linux@roeck-us.net>, Daniel Palmer <daniel@thingy.jp>, 
	Romain Perier <romain.perier@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-watchdog@vger.kernel.org, linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: add the MStar M7642 watchdog
Message-ID: <20261214-premium-ethereal-oyster-dbc5ac@quoll>
References: <20261210085155.7-1-emfox@debian.org>
 <20261210085155.7-2-emfox@debian.org>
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
In-Reply-To: <20261210085155.7-2-emfox@debian.org>

On Thu, Dec 10, 2026 at 04:51:54PM +0800, Emfox Zhou wrote:
> The watchdog built into the MStar M7642 (MediaTek MT9652) TV SoC runs off
> the 12 MHz crystal; the timeout is a 32-bit tick count split across two
> 16-bit registers and the current count cannot be read back.
> 
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---

Except build failures, please also address somehow Sashiko reports. Let
us know if something is unclear.

Best regards,
Krzysztof

