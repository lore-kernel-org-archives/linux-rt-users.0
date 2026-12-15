Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372376;
	b=KL9p+RcZQ4KblCOjqqk09HIVck6yCK62VXlKtBFwU/YC2CjlWSEJRn+eqP837zgc9OAu
	 iTTG3EOW+RCGaLW+L6YlgCoVpOrFlmvOurMV368fHjfJnIJORBOdMaJnyGE6Dh+0Q+k2B
	 Dp2cDFlAJmNyvBCmcZziryCnbe4BdnfjxXHAzV08HQ5M9C81Skdd75ioDDAIHByCvx0tU
	 NNdYhgOenWAQwDabubtuQNFZJjW6DM8wdEIlTZW9mbE73VXJZRIIdSNf1aO77IoqFoueO
	 N+vXq9v5zICrvcW5fURXTA30QwQ2armhmUJZMK5D4MCXwi9Bcw5UpntCsple7OiwmgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372376;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cp7cXvYQEvlrNCPRNw/Cvn2OO/nLowstg3ptYOGpQHM=;
	b=ULEA0gLCB2IXzqtsz1h+DPYx50lv4fYvfdh1xdkH4x/kjqCnG6hclUHHNz27jR7m9fq4
	 J7URDl3GFW0jrC9ZlKW9SemCI7EvZOVrnjvIzTch+3haWtk0XGP/PYSIhOjFLUEgjkNSG
	 Qpmzd8Z686mWrDr8jM5WbpU5xeWlvN1CEJA6QhK0fcy1BgsiaI1c4QWULppp8XaW1RtZf
	 9b3HAKUX1sluzHFlT7GTX533IFigeS76Jr+KQYJRqh027eNX1HKOOUoPtreHZ8wHa6ovV
	 8+DNrXREAHOaeoMLlul78o0RqbbUbdeGMMnjk6VCf7ClXdbOyGEDtk3k8nolPFNtZxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jQPzxX+C;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="PAwSl9l/";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A8F9606A324
	for <linux-rt-users@vger.kernel.org>; Tue, 15 Dec 2026 22:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A8F9606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jQPzxX+C;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PAwSl9l/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797372374;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Cp7cXvYQEvlrNCPRNw/Cvn2OO/nLowstg3ptYOGpQHM=;
	b=jQPzxX+CcbC6+L7L8Xi9aQ+VFdNWjtJV3qU8VKLWzJSGBCgLNrBZYa5Oh1VPPMafotBTUk
	Kx4NMBEayo0q/04lB2Gy5jzHD+caltAKNh7p/fVFLDDJO1GVFekh7h5ksJ3e21jNeS9e8H
	eTwZ4/qRRcJhnPEQZeyGgskNiFjBeog=
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-573-WZNzM8_FNTSjp5yEher1nA-1; Tue, 15 Dec 2026 22:06:12 +0000
X-MC-Unique: WZNzM8_FNTSjp5yEher1nA-1
X-Mimecast-MFC-AGG-ID: WZNzM8_FNTSjp5yEher1nA_1797372371
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so1578254eec.0
        for <linux-rt-users@vger.kernel.org>; Tue, 15 Dec 2026 14:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797372371; x=1797977171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cp7cXvYQEvlrNCPRNw/Cvn2OO/nLowstg3ptYOGpQHM=;
        b=PAwSl9l/z2/x6jOx9GR7eSVVihciH9pqhADUJftGZDQuqDoRKcp4F4razDNh5ev82B
         DsLga3pX6LPc4zReC7qcz7bWqDf+BvP2MYXUcoMEmYvte6+jI1ysBZKO0+A9oxSJuN8L
         Jhrl4YyLtbWUhD3P5Ki1nAxxvl6J0cbf5aeZV43c4z3rWfgY99eqtV1F1gErD1UWt12M
         svjD9KpLn3m3x3p5p371rXT1ZL3CSXZoUdED8dLsGAZpBsT1aUdP644uvDdeWpnkM0lN
         oGPOwKL/bcKBE72UCWHJCcvOCy21V/pFtl3o/JUY+pk8foBQZb/2wSG4pLlbEZfrsz+4
         Ja0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372371; x=1797977171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cp7cXvYQEvlrNCPRNw/Cvn2OO/nLowstg3ptYOGpQHM=;
        b=zQIzAlPDQQptQBkJWz8aDICg2TvFrBbCUXkklDIl/A84PJsqCZjGqO8fF/MUxuuVYN
         +2whc7KnD4iUVsOJfMwb8Mg/u1RhhGJodWDhK6hxX6Yllrbs9qJ70Yq7sLfHaNtF/JmI
         CM/dcpeOcSWW72jkHbyEgMbG/L4ohWRbDJNWh3ApNcH5TGVLOCHlJUoFkgzMzaXBtcyR
         hbzOOdsG5Me9DSs9FFHktG+V8u/ux2JhJ7TlS+P2Y/y89EQeXTovPvj+sBmo92dJh8oq
         KdtRBC3G0ZWfgMABKXEPAp6R0pX1SOyQq1m9T1ijODiKS4FbAX5azggiJCgz6NA3au/i
         vBqA==
X-Gm-Message-State: AB4q+uG/J8kUYkfu+OO0IJsXG9rPu3/rWgPvCWY5x41HeXvFtw+hoWQD
	/t8QBziKyCl7ZTYvOYSGUPmGlNOf2RLwDeXIcGVMCljooJqunacuOVh3Yqn0uUYIyPLBm4rrdlv
	NZr32LE4wN2YdqKCEX1xPDyF4OYCoEsOtAjkQ4+QhMe8e8LcBStCJWy3E0vTOX8ZDJrtr
X-Gm-Gg: AZFdTZfAF4nytcmqYFHrj7iQcP9mC3vmbJL28VShCkluxovgdf+nB4oePVrcLZo9cZl
	H3lUFl8tcnUuuk3KPZjo4VbmTfCZfE91Gbc5Q30hd8CXK5syMckNAlgaPQCUzZbMfQQC7Va1S6e
	cIBMMqS4jYMpEfuNNrppHB4iR9L+bXCglGpi3ACO+nP1Rh6lyoW2nllPKwOExcgqalXUUPZfAMC
	SMbV4LCh0M4Sfb3kN6gqiCVKwPFRHQzRZD+qM9HfhsJzZQTqxTsPhliFUW0fNIESZZa1tYHdi4S
	Ag6yRadHNlsYpOl8uu6lkRNVRJmRi1p1ewsjNEOn89zPN5PB6dPaaRxdGmCotusIY1yvAe3GBnt
	H4KVimcdbxw5tRFbPDxbD/vv5PI81XI+tVPhzXR7q0+7lODeTguuRLNpSW46LhwVFQTSB3lCUkq
	lWdfLvGebwLg==
X-Received: by 2002:a05:7300:3243:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38a542d661cmr992204eec.6.1797372370794;
        Tue, 15 Dec 2026 14:06:10 -0800 (PST)
X-Received: by 2002:a05:7300:3243:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38a542d661cmr992160eec.6.1797372370174;
        Tue, 15 Dec 2026 14:06:10 -0800 (PST)
Received: from luyang-thinkpadp1gen7.redhat.corp ([104.160.227.17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm6907602eec.0.2026.12.15.14.06.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:06:09 -0800 (PST)
From: Luke Yang <luyang@redhat.com>
To: jkacur@redhat.com
Cc: linux-rt-users@vger.kernel.org,
	Luke Yang <luyang@redhat.com>
Subject: [PATCH 3/8] python-linux-procfs: Ignore and clean build output
Date: Tue, 15 Dec 2026 17:05:59 -0500
Message-ID: <20261215220604.1322180-4-luyang@redhat.com>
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

A build creates build/, dist/ and python_linux_procfs.egg-info/, but
.gitignore covers none of them, so git status showed the build output
as untracked after every build.

Add the directories to .gitignore and remove them in make clean, so
building and then running make clean leaves git status clean.

Assisted-By: Claude <noreply@anthropic.com>
Signed-off-by: Luke Yang <luyang@redhat.com>
---
 .gitignore | 3 +++
 Makefile   | 1 +
 2 files changed, 4 insertions(+)

diff --git a/.gitignore b/.gitignore
index f8fbd6f..cf4d08c 100644
--- a/.gitignore
+++ b/.gitignore
@@ -4,3 +4,6 @@
 *.tar.xz
 procfs/__pycache__/
 tags
+/build/
+/dist/
+*.egg-info/
diff --git a/Makefile b/Makefile
index 6819214..a898501 100644
--- a/Makefile
+++ b/Makefile
@@ -12,3 +12,4 @@ pyclean:
 	@find . -type f \( -name \*~ -o -name \*.pyc \) -delete
 
 clean: pyclean cleantags
+	rm -rf build dist *.egg-info
-- 
2.56.1

