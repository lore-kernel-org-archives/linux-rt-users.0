Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372379;
	b=o1FyTS2+y+oI8wKTgMhMcAeIkjozIkn3rSlI8Q6CLmc11+/4HADtQVki2zaaw3Ir5Zpe
	 guCmBHqIRsHpbJ6aJyPxC+OUl5Edj+WaOpGBEqSW0zGt3cmKKt2ArlQ0SD+TzqVT1RtQV
	 qO5N72vP90FGn38OujNJUt353zW7SejXQiGiiKWBGCLRTy2FZ5los0ipsjc4CxVkLtYtU
	 aSyKSW6AEWDvYMiOHkN9Nsyp4NhToXLzu46EqxSulLjedRWwA9euKhLqH7a77iZ0Goaxa
	 FrncL81dj8X0Iy2YT9ls/ogM83NgjLhy1wmjRNA6lJRW/H7K02oovGgbT0TIZGdSfQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372379;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jhyNQPe0ghDqADHh62T585ldBgFzeqdgwT3puVMxDbc=;
	b=C55uboKIGyJW6JAVlHCChCO2J6OGvBsXdFCiVfZifQTai+oeesp1izmKiRCzBnisrx+2
	 wM35hxcvu2hfmMCrNI0CtPpoLqWf1NSnV8b644u8zNa1zibdBl+cElMLBO0FCnuw2Gr5D
	 hyBPkwTPaazWEWEStAq6xc1h93dxG85hRPD9s0xH9BGBRFXGZMWJWDXcJk1JY0cDZ2+Fb
	 E7QYNJ11Q1riDhT/JjTTysDNAZCOgv+CgNyeoZLDX89RhVmrIKOA4IlaW4sSCQF6OcZyK
	 AiGvA/3CWmpVUTEqFEuGwa+V2azBAkGXyuYvnCF3Wz7wMdDoHpzFnZMqYy9zZE6PpiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UzTuqSbr;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iqBTNNIS;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D89606A31D
	for <linux-rt-users@vger.kernel.org>; Tue, 15 Dec 2026 22:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UzTuqSbr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iqBTNNIS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797372377;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jhyNQPe0ghDqADHh62T585ldBgFzeqdgwT3puVMxDbc=;
	b=UzTuqSbrYLzoEr8PrGbalNKeGGFmu5aa2uW5jN7OD6/dfzoCRNbwmhQ9uuAFyNmty3oU7A
	rczAtPMAZULACaZwOg2dKqLVg3daWHXhQ2wqGQINP9c9x3f8AjFbqlohoNP3VRqe1Fvp6a
	fG9kn4p7cmMPpx4Fd/HoGinp/cJ+jhg=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-538-a3FECAwNN8-PRPNjelSv7A-1; Tue, 15 Dec 2026 22:06:15 +0000
X-MC-Unique: a3FECAwNN8-PRPNjelSv7A-1
X-Mimecast-MFC-AGG-ID: a3FECAwNN8-PRPNjelSv7A_1797372374
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso1662037eec.1
        for <linux-rt-users@vger.kernel.org>; Tue, 15 Dec 2026 14:06:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797372374; x=1797977174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jhyNQPe0ghDqADHh62T585ldBgFzeqdgwT3puVMxDbc=;
        b=iqBTNNIS0Svafv5jP70XIivkBaYrsPT+de+VqAQTI6aY2J4eZWGzbqrrUkc/FVYURJ
         vdugL4T/HVZ5alp6KqfUPKSIgpCQaHAHgcOmuMCzKRpj+uqyXJwMd4HPp7gHKostL+un
         SxniUBKSJvoOy3XGyTavFs/Yo/7jpJMvQyfnWYE2F8hcXgIzWuq+hTgYCsM7DaCGoU6x
         qsPPJbbhSjH6exPM0fnuyja4Pihp8TmfBwxfom3SOm56dmnIYPCDMdTJpgY3apJ9rN/V
         LFfd3SFQR8/FZo8X0qXyZ7rntC1D49LkRmpOe2xfG8dF2EMsD28DCaIkf1n9MXVuyZk3
         4gUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372374; x=1797977174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jhyNQPe0ghDqADHh62T585ldBgFzeqdgwT3puVMxDbc=;
        b=2spG8vvvw0u+74khy3OAgwiy+DRNZxC9UCODnopqzFpZYCbF1GfAQbTt2eHL2LN9xg
         e0Yha6iI5Krqk3tuIIpx84UGh533wrJoUZ8phOdvbk04QQ/WeyCLuhTnrndvBAWI8WSE
         MUNlK/ldZ3d5jya/9BicdkbfDKnhfrAkiz6WHwAXFZWyFwHGTTwm0zNBimimxJ/Lg5F+
         RNrmrJsyXuxx0Qmi7iLvAq6kOlTSv6cUv/8O/IqPicuf8DckcFcdLYEgGkChfZpTsT7p
         oU+BOJC5jKys+iD7wwtPjdstc4dM9d4Brm5DlY3UFrhANEz2xNcDqyOqTxjnMmVFTDNU
         oKwQ==
X-Gm-Message-State: AB4q+uGXQTnU0UICTZQvGqBnc1noroupGJH5iTH0W9RGHsWphCcda5U2
	GSz5p6L+bJSH6b+2DO99CtjtBrRd2lS1WTk38lR1TKsMqV/t7+Elma4RKXxJ6OZNe8RPMSQqfSH
	h2uqlk9b1d8aN+6vSyaJBuDwheJFb/5bhLumeKE6B8IFb/B7jEU7/k4naNLuFgXBFba95
X-Gm-Gg: AZFdTZd+0qSLHZf3DkKWbLRPL5LlE5J+ubfFc3BZEhEMNrVfgTaatcWWM2XeclwncdA
	Hw/KM8mCNmCfnS3bmw/fTIC460JAsjlU7YvcWbt5v9A+TVaci795aMdPgXMHApvrxntM7bvBj/z
	7Y0n1nPcmq/B3kWsAw4PRAJ1T6oPIRQxyOZZuttC8X/zYVGyI1cqTO2abvAUfdxtogqOQCJ5MMD
	nmXJ/OFepAxwwhItcElYhfojSFyJSlAlu/P5/OZSVmpNSTJni5chx0RZUxUHOjnoo9QyOlWvuFR
	3aCpHjUiFmNy7589Wm3ct8cgpBXz6MlolYC5WgrX+EDI2E+5+SogBK0IUPjlUYR6OBql7BVSk4f
	yFjfztkbufvSIE91k9bs1MfzCVVTjBHLKvsZuDxVJSPPfw7NGZXiv2thka2OwFUcGZ+XRsAzl80
	w8bYCCZbQomA==
X-Received: by 2002:a05:7300:7246:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-38a5431ebdbmr882994eec.26.1797372374113;
        Tue, 15 Dec 2026 14:06:14 -0800 (PST)
X-Received: by 2002:a05:7300:7246:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-38a5431ebdbmr882961eec.26.1797372373546;
        Tue, 15 Dec 2026 14:06:13 -0800 (PST)
Received: from luyang-thinkpadp1gen7.redhat.corp ([104.160.227.17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm6907602eec.0.2026.12.15.14.06.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:06:13 -0800 (PST)
From: Luke Yang <luyang@redhat.com>
To: jkacur@redhat.com
Cc: linux-rt-users@vger.kernel.org,
	Luke Yang <luyang@redhat.com>
Subject: [PATCH 6/8] python-linux-procfs: Support the Python 3.9 baseline
Date: Tue, 15 Dec 2026 17:06:02 -0500
Message-ID: <20261215220604.1322180-7-luyang@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215220604.1322180-1-luyang@redhat.com>
References: <20261215220604.1322180-1-luyang@redhat.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The library has to run on Python 3.9, the default on RHEL 9, but
pyproject.toml declared requires-python = ">=3.10", making pip refuse
to install on 3.9.

Assisted-By: Claude <noreply@anthropic.com>
Signed-off-by: Luke Yang <luyang@redhat.com>
---
 pyproject.toml | 3 ++-
 setup.py       | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pyproject.toml b/pyproject.toml
index 0fd6a02..9b41445 100644
--- a/pyproject.toml
+++ b/pyproject.toml
@@ -15,7 +15,7 @@ authors = [
 maintainers = [
     {name = "John Kacur", email = "jkacur@redhat.com"}
 ]
-requires-python = ">=3.10"
+requires-python = ">=3.9"
 dependencies = []
 classifiers = [
     "Development Status :: 4 - Beta",
@@ -23,6 +23,7 @@ classifiers = [
     "License :: OSI Approved :: GNU General Public License v2 (GPLv2)",
     "Operating System :: POSIX :: Linux",
     "Programming Language :: Python :: 3",
+    "Programming Language :: Python :: 3.9",
     "Programming Language :: Python :: 3.10",
     "Programming Language :: Python :: 3.11",
     "Programming Language :: Python :: 3.12",
diff --git a/setup.py b/setup.py
index 223c538..e60fb6a 100644
--- a/setup.py
+++ b/setup.py
@@ -32,6 +32,7 @@ Abstractions to extract information from the Linux kernel /proc files.
     packages=find_packages(include=["procfs*"]),
     scripts=["pflags"],
     install_requires=[],
+    python_requires=">=3.9",
     classifiers=[
         "Development Status :: 4 - Beta",
         "Intended Audience :: Developers",
-- 
2.56.1

