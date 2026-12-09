Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775252;
	b=NnzDLd1lT7+cSQEg5i05Yyb14W+C4vCU8/8+JX4/Jt/ekcmXqsgMCd8JBKOT1BxFUyab
	 mtX75+5pScI9JMtFggvcfrOU4VFGVsww9BPylJ4nBXpbIr7IfJxWpRCcav25nWKQqofzA
	 Hlq1IvRg5uWcIWHcpfExqEb9NuBifr8dK3CilgCLb2zlFUXIulxbLnElTrdaUG24i1M+f
	 rIQ4QYbNUXErOtk6AhxnNAnnaWw55USvESw7REk2DUn3biCngZ2QeqC5Xt3wkJD10ZHaO
	 MLodrUQ2RUMmnK9TV5g7rlV7mjODEBmSiaQdlj6WVzW6aSF9IbHWxUWyCQASna54lhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775252;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Scanned-By;
	bh=3vmQxFoQVj3TueFwjJSgTp2OEQT0GM2hX6SnSUVuXYw=;
	b=TRs5cQFJL2OVmFg5IH4OeWNMsT31MKeX9Hw/m2pefaSpn7KZQsOVQge4fXt6a9nu9FmN
	 sf7QUjnwIJ/BqfFPF14gcGvR/JT7c0FEDxjtWJtq4jFFD5X56a6wLZ8nuBfrnXUZXK6qO
	 hDPSx7dD5W4pCVEta3/sWrfEDMtxutxLuoBHn7AE0t6PyOOk1IqDYfpOjz5sjyszcy3D9
	 Bb2ZvX/ZbkIZocyrJrlejVSyx+qYR1zSlefTJR2oAowDDyDS2AT1ZVBlFXLotiLerzVXu
	 uKOPuXTKItGOzP65z7BlL6JLFw+AJ//4mkO+HjuCde0WJDLRCMzsH6s67rSp9RxAagA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VO9hw8HK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67249606A32F
	for <linux-rt-users@vger.kernel.org>; Wed,  9 Dec 2026 00:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67249606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VO9hw8HK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796775250;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type;
	bh=3vmQxFoQVj3TueFwjJSgTp2OEQT0GM2hX6SnSUVuXYw=;
	b=VO9hw8HK4q25A/uCrPS81lWv8g6kZ+L6LdIdmG55G0ej/wl01BtYQ61ubMWU8Lh7IPn4xg
	jBtHXny9a1l8kMFrv0ouhgCG19rJwQK+bfURQ7YSnr+WTynzT7cxgfZF/1BLyu8kzB8ILC
	3gyDRB5YWibTFvi/94jAA6Ugb/d31K4=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-232-NJtXL0PLMpOcBr_h6MNJvw-1; Wed,
 9 Dec 2026 00:14:06 +0000
X-MC-Unique: NJtXL0PLMpOcBr_h6MNJvw-1
X-Mimecast-MFC-AGG-ID: NJtXL0PLMpOcBr_h6MNJvw_1796775244
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 0EB4A18FDFCD;
	Wed,  9 Dec 2026 00:14:04 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B49C2195604D;
	Wed,  9 Dec 2026 00:14:02 +0000 (UTC)
Date: Tue, 8 Dec 2026 21:14:01 -0300
From: "Luis Claudio R. Goncalves" <lgoncalv@redhat.com>
To: LKML <linux-kernel@vger.kernel.org>,
	linux-rt-users <linux-rt-users@vger.kernel.org>,
	stable-rt <stable-rt@vger.kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Carsten Emde <C.Emde@osadl.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Daniel Wagner <daniel.wagner@suse.com>,
	Clark Williams <williams@redhat.com>,
	Mark Gross <markgross@kernel.org>, Pavel Machek <pavel@denx.de>,
	Jeff Brady <jeffreyjbrady@gmail.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Luis Goncalves <lgoncalv@redhat.com>
Subject: [ANNOUNCE] 5.10.273-rt169
Message-ID: <axidSVl6JOJJAZIV@redhat.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

Hello RT-list!

I'm pleased to announce the 5.10.273-rt169 stable release.

This release is just an update to the new stable 5.10.273 version and
no RT-specific changes have been made.

You can get this release via the git tree at:

  git://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git

  branch: v5.10-rt
  Head SHA1: c716465e70d7b56817e03f9d0efb99422b616e9b

Or to build 5.10.273-rt169 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v5.x/linux-5.10.tar.xz

  https://www.kernel.org/pub/linux/kernel/v5.x/patch-5.10.273.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/5.10/older/patch-5.10.273-rt169.patch.xz

This release has been tested under KernelCI as:

  https://dashboard.kernelci.org/tree/stable-rt/v5.10-rt-next/v5.10.273-rt169-rc1

Signing key fingerprint:

  9354 0649 9972 8D31 D464  D140 F394 A423 F8E6 7C26

All keys used for the above files and repositories can be found on the
following git repository:

   git://git.kernel.org/pub/scm/docs/kernel/pgpkeys.git

Enjoy!
Luis

