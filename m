Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575830;
	b=po3RWu8lHCZQG5epUqXmtuRZE+ez+zGIkAzWfs+lwCUE+3CxFIYom7QQ7/vBaPqv168F
	 N5FXW1HD+2nG55G8cfejDgfz0RyFCbIkewWeKpEp2qTkdUBFeuL7ezzkmjWo8mqT7fIsH
	 0SgRwQvExEdY65Hx4tssqURltWqOa3jyyflpEUWiuOYACF5r/P4uvXpeA9lgoOwv96x3b
	 ctgoLkE/2uNfOSXcXCYUIT+gSIQveJruDzVV0tu4CLnmTDvDmOeQ4bR+iRu4W5SJPJSxo
	 7NWwhEccj3pvPpY1dV3x+5BC/PwXrVX/Z4I+ubxcPDF4Y7kIES0LOde8hSWQ8g//UXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vo4BngLNR9wLPXLz7U0btENzJjpR/JuEGFTNPgOmDSw=;
	b=0t1PFBs27fMjXKm1D4ImL602eo7k3zy2JbLv6lxGux7Q8ecg0rqUlNo+rdAxC7lqhrPn
	 C9LM/tBJ4BKJefNEtJnPdUdtJpzS7zq/IjdLodJ7aDF7fzHsYdMK4v76H0F1XgCmuxWPG
	 Zj6BuGiFEy0PAqm4Qy3WgZfd5t4TttBavuLHSTSeNTHZrQMOr35QyuSrcD9Cqkwd0HbkP
	 D8ragY4LPa/6hH9WXFmpneqS641TkJFuaxxX40iYdH0O/jmiOO4Xq8eRK0rR7vhJQc3wp
	 MWDWpFCTKj2v/RXA4jw6s5Jkmiu3IWC9XeLdRlsUzuzIFdF9fyjCvJicXgSzSWNBtxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okhvQITI;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC93860A3821
	for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 20:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC93860A3821
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okhvQITI
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55fc7e8596fso70859151cf.0
        for <linux-watchdog@vger.kernel.org>; Tue, 29 Dec 2026 12:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575829; x=1799180629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vo4BngLNR9wLPXLz7U0btENzJjpR/JuEGFTNPgOmDSw=;
        b=okhvQITIM3wpVDYoGE6+xN9Zj5AWoECFWdo+fbEIK+s5ekjeCWqe8eo9nXWGBg0ACM
         nDv+j51zT6SAD3HzBhKL3aTCx96T7TRne5WOaTTT+DxggS5K1e+mCNsfyix83+E0/W8p
         kfpitflWQU8sRXGOohVA/HU///SMlLSDVlNd0qCNYASdkxYnH5JS+cCgHgSFh3OuWS6d
         al4v6FQJ+UpAFBniJFHOhb4s/9VkrrczPJB7vLTwukSPY9HnKrxW7Ey8wYjf32OjRaTL
         xSH15/JkU9chr0zkEwxvkCX5k+QLLSxHMa7K3/LcKPPz6gVx38psD2wuQ2nwYMWwfUGt
         6Mng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575829; x=1799180629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vo4BngLNR9wLPXLz7U0btENzJjpR/JuEGFTNPgOmDSw=;
        b=q6DjRt+f/W4K9Ed0FRvzYgeUcT4RxBTIbjU4f6Obvpid6mw3XSaDvyPRIk3fD379DD
         7DbHCyeaKbVvxqlMhizwb+O6AFAkW0jjrupMAIcDN7vrHkRNUIHToefUdcQtUivxlc0Z
         8t04VkN8+FDvZZS4ANhcCCAMPBTg8uiFTIroLCrQ1KkllvsMUqt1vh+E2W2Db9vB0c4A
         jFA4xtPH4jIf1cyqDkMEgJkuAr2PTmErjp9W3G7F3bia1dr8UyODRK6pIAysXt20Rl8n
         dUU//ZHrC1bjNN+zBlMYftKwQAw7hEzsnv3LobxsYFCioXivALWAlnXqYYpHMKSx96zX
         sDFA==
X-Forwarded-Encrypted: i=1; AL+hErHweOW8j7HzAfNCDQKgcwkuoJd45Me1+bfzLBjY7VY+J5bfL4A9PUuI/eovKsoRZXfBVgo/EtRekJ1wS+D6Sg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHzE8fnPLcY2imxjDB9WQRkWy0h5DwCnVqFXo2mPgYjHHbwGZr4
	CHiW9MhFFeyJL+tpXzCbV35t/RPDvrDQL53BHfZB31Vr7GGZbB23rU6X
X-Gm-Gg: AZFdTZfu+l9nNxwBbf9fsyFUVO1j9Xr6KPeZBzIghnkWCssx7Q8StTy7Eh08Up0Sy0a
	PNtXenZcf2dj1zfJ9H/BKoOUMbtuIqg23rs6BV9v4nRID23Vi4i8LHHQUQaJjGv4nO1xA7PMzH5
	Sj4plzwlxrwSY1jg908PlJNQJpgbq4vvl+ZqTfuzUkQRJMoc2idlaKhuHNTwlsPx8fmKDaHJhmc
	GZ9xqqNUshd+yQ53gg6ePOLEFqoC0VwBFGVesePmRwLO3qD8E/vs70YZWEjlpsHGK/lWtlMYZX5
	NL9oHTBqUQ2186gqBUXfWssIqrc+U9FB5gLVyYdRbNEIWQzf5wq0q9EEghOUalzbLI7VG/2bFx5
	TDy2XVeehPWZEAY7pLPnJBoNxBIs8HL5Et3WujIOWXNSkycvEyCOpZFz97DnxZacHLSjR2TwXZz
	jKyooo9HJH0OhvoCiodvRV+SmGMOiIq+PRCuu6GA1wzw9KvajYlMr1Hy4cbMOQ2/JT6vvyXJngx
	YJZ9Yix1nzFHyeK32/HR+m3uLVcyyggGE9qhC9bSJ3Yi6tvcdmlT05vuhDajDm0OBIUj1jVX1pL
	vqe7kFSeClblAknA37SMBUgsOZfs2daaiQX5UUWlG1jDU3X6VChrwE4OD9NdRNSTMRT9ypKPUlj
	BLORH78WelgLAqNzq3Qu8cLbjMs/1bF09mJNbKzJsDoPO4TMefqdZ2hoPf9vRWw4ac7sMdVrwDv
	V9Cu1wLw==
X-Received: by 2002:ac8:5984:0:b0:560:34b3:37b with SMTP id d75a77b69052e-5608f4c3d01mr362107061cf.14.1798575828701;
        Tue, 29 Dec 2026 12:23:48 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:48 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 09/12] soc: samsung: exynos-pmu: Add support for gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:52 -0500
Message-ID: <20261229201955.731569-10-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The PMU registers of Google Tensor G3 (GS301) and Google Tensor G4 (GS401)
can only be written by the firmware, with the same call as on gs101. A
direct write results in an SError. The firmware has its own list of the
registers that it allows, and returns an error for the others. The
watchdogs, the reboot modes and the pin controllers need this driver before
they can probe.

The clock output driver does not know these PMUs, so its probe would fail.
It also writes to the registers directly on resume. Do not create its
device for them.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/soc/samsung/exynos-pmu.c | 15 +++++++++++++--
 drivers/soc/samsung/exynos-pmu.h |  3 +++
 drivers/soc/samsung/gs101-pmu.c  |  5 +++++
 3 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/samsung/exynos-pmu.c b/drivers/soc/samsung/exynos-pmu.c
index 702f7d21eda7..91ef9582da0f 100644
--- a/drivers/soc/samsung/exynos-pmu.c
+++ b/drivers/soc/samsung/exynos-pmu.c
@@ -128,6 +128,9 @@ static const struct of_device_id exynos_pmu_of_device_ids[] = {
 	{
 		.compatible = "google,gs101-pmu",
 		.data = &gs101_pmu_data,
+	}, {
+		.compatible = "google,gs301-pmu",
+		.data = &gs301_pmu_data,
 	}, {
 		.compatible = "samsung,exynos3250-pmu",
 		.data = exynos_pmu_data_arm_ptr(exynos3250_pmu_data),
@@ -514,6 +517,15 @@ static void destroy_cpuhp_and_cpuidle(void)
 		cpuhp_remove_state(pmu_context->cpuhp_online_state);
 }
 
+static int exynos_pmu_add_clkout(struct device *dev)
+{
+	if (pmu_context->pmu_data && pmu_context->pmu_data->no_clkout)
+		return 0;
+
+	return devm_mfd_add_devices(dev, PLATFORM_DEVID_NONE, exynos_pmu_devs,
+				    ARRAY_SIZE(exynos_pmu_devs), NULL, 0, NULL);
+}
+
 static int exynos_pmu_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -591,8 +603,7 @@ static int exynos_pmu_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, pmu_context);
 
-	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_NONE, exynos_pmu_devs,
-				   ARRAY_SIZE(exynos_pmu_devs), NULL, 0, NULL);
+	ret = exynos_pmu_add_clkout(dev);
 	if (ret) {
 		if (pmu_context->pmu_data && pmu_context->pmu_data->pmu_cpuhp)
 			destroy_cpuhp_and_cpuidle();
diff --git a/drivers/soc/samsung/exynos-pmu.h b/drivers/soc/samsung/exynos-pmu.h
index fbe381e2a2e1..a985f1616711 100644
--- a/drivers/soc/samsung/exynos-pmu.h
+++ b/drivers/soc/samsung/exynos-pmu.h
@@ -32,6 +32,7 @@ struct exynos_pmu_conf {
  * @pmu_cpuhp: Whether or not extra handling is required for CPU hotplug and
  *             CPUidle outside of standard PSCI calls, due to non-compliant
  *             firmware.
+ * @no_clkout: Do not create the device for the clock output.
  * @pmu_init: Optional init function.
  * @powerdown_conf: Optional callback before entering target system states:
  *                  SYS_AFTR, SYS_LPA, SYS_SLEEP. This will be invoked before
@@ -50,6 +51,7 @@ struct exynos_pmu_data {
 	const struct exynos_pmu_conf *pmu_config_extra;
 	bool pmu_secure;
 	bool pmu_cpuhp;
+	bool no_clkout;
 
 	void (*pmu_init)(void);
 	void (*powerdown_conf)(enum sys_powerdown);
@@ -71,6 +73,7 @@ extern const struct exynos_pmu_data exynos5250_pmu_data;
 extern const struct exynos_pmu_data exynos5420_pmu_data;
 #endif
 extern const struct exynos_pmu_data gs101_pmu_data;
+extern const struct exynos_pmu_data gs301_pmu_data;
 
 extern void pmu_raw_writel(u32 val, u32 offset);
 extern u32 pmu_raw_readl(u32 offset);
diff --git a/drivers/soc/samsung/gs101-pmu.c b/drivers/soc/samsung/gs101-pmu.c
index 17dadc1b9c6e..a49db8ec0e72 100644
--- a/drivers/soc/samsung/gs101-pmu.c
+++ b/drivers/soc/samsung/gs101-pmu.c
@@ -329,6 +329,11 @@ const struct exynos_pmu_data gs101_pmu_data = {
 	.wr_table = &gs101_pmu_wr_table,
 };
 
+const struct exynos_pmu_data gs301_pmu_data = {
+	.pmu_secure = true,
+	.no_clkout = true,
+};
+
 /*
  * Tensor SoCs are configured so that PMU_ALIVE registers can only be written
  * from EL3, but are still read accessible. As Linux needs to write some of
-- 
2.98.0

