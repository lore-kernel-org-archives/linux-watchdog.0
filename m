Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679420;
	b=JFEB1EfnE3m6mKr77aESTd8fGUNfyGkvOdQlb4exr5TIVX3zwI7PDZfRcKUfJmF2hYVq
	 gMgeaMy+PcqWY6/umLV8MUvgM6iVPEVH4AgVflw3DEx7Wh9ch+voRUQGCExv7QGEfx8Nt
	 ePf+dG5bKbt49PIt3oF4+p7EnjEKFiGOvuTPeYpfIx2RiI8IEkvDMznrx6/mBinOuUXot
	 eg1LP0uFnY+Zzra9pJBvljVli6kYhpIwBNk0TARlI2Ys+lEcKSbpNXB9yqADqEZ6s67Ry
	 6Rus/EllHDRDCMTP7OX8MtMlg8gmlDXA+BouK18Zo3nQ6EU5Z+xwtgnOwUMuun/WN7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679420;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Kfal14iFgWI6UBMt5pSvV+QzN4Q2771VVdmRLsrdL/Y=;
	b=sW+A6vYV2fJorRMV+p3Kr5rL89+Zk4tzqYnyikL6+m2RJLUQEk/xnHWZ+N+kBWIbWC6V
	 CFpxjDxVXssRg7lQ1nd42W+C05bBeOi+Or1E19zttgt75YEjl+uaMoGi0IXzH/vS9Z9XN
	 Bdd+riv+/KlM7kkBtWs13w39DoWxa3dScftM86II1rmIkeAhD0eIuuqUm6ElXMk9UdR72
	 Nw+UxZxdyYbSOyZxa01nZcta4HRsohnQ4r8UCG1tUilo04h7FdKBMftiLwLZ4WXaj68LI
	 7AGMiXqnR6DiWfibuhLkRQw3ePwdgXN+Cx9pPJYHYF4MO7kRQao09ugLUJJIlQaNS7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6y55x7Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA39606A69E;
	Mon,  7 Dec 2026 21:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6y55x7Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BD171F0093B;
	Mon,  7 Dec 2026 21:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679420;
	bh=Kfal14iFgWI6UBMt5pSvV+QzN4Q2771VVdmRLsrdL/Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W6y55x7QFY8zZ4RYpHesv6sq1yS5pyuanp63BW+1lq1oqmSH6p+dBqavjJa9jpJq4
	 A4AOHmvaigY+KUaeQ5wHs++97NPYNs77sztAcNAArMVWLEUPuc3RZTsDeOj3fYqt7x
	 BzJgFoHIZfmSx8AOTZ4Tthgvow2v5BgBxR7QzC1srGy2wBfL98Eg2eW9eshgEm7jZX
	 r+zRHXPFOmXtXq8sl4zgZCp6XJ7/gDHT+X2mlhG/c4rOTbNuyRM20kFOnsS01yrpTC
	 2xTsmgYOkG/o9grmcuX/uoYQfGA2zb/w/LneX5ADdO/jcyAWmcGEqgfdauVgTSI6GR
	 h8sPguHBipaHw==
Date: Mon, 7 Dec 2026 15:36:58 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	Rajendra Nayak <quic_rjendra@quicinc.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: watchdog: qcom-wdt: document the Seca
 watchdog
Message-ID: <179667941809.3397075.9717749620816091542.robh@kernel.org>
References: <20261130-seca-watchdog-v1-1-594de8ba2b95@oss.qualcomm.com>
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
In-Reply-To: <20261130-seca-watchdog-v1-1-594de8ba2b95@oss.qualcomm.com>


On Mon, 30 Nov 2026 10:47:35 +0100, Bartosz Golaszewski wrote:
> Add the compatible for the APSS watchdog on Qualcomm Seca SoC.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/watchdog/qcom-wdt.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

