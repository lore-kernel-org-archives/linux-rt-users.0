Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271760;
	b=RlXcW+fgPWb4TH6hj7xe+j5BoSVtYATdIIL3zrRfVTxo+LI2bZ91Ew6ZAWrkuQ2tyt4M
	 HxKHhILSzzyMWoI5apU8qTpHOTyejho1C+w3Utxb7VrPmgdCtc9aI51m79CT7LRR3Mswj
	 BPmOCrXMjgT/Myge0vTQjFFL8T6xy+tR9yVwuVKfxOPSj894DCIizICWIJ5mzx2XnPGtJ
	 D9nv4iuDvNGs2k0DGsmU41gunjXdUPQx1U5LAf3ik8zt5J/PgcCBRrLudiVeSMh1SUY2u
	 IyMZw+p/KGzHnq/RGs96Vy3wSHgCJLIyS66lYp74zkQeI9ZT5n8VSVDKlbKJJxI3Tpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271760;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Scanned-By;
	bh=Q+xaXgSjKFYh8dWXvXqsfKzPdVmiXME6spVoHn+Pk0Q=;
	b=3py0lXp/87d0nYkoDdzCqpiTJMa6la2JTs0YdlZVtGubKlLgKWXM9ob6lwS5aJDWp4Fe
	 vyRIOCqoy7td7v73hAwXwFxLTCGzpGtgLj6BGcMwLXc9HN7/mMg3tEmICSf4v4t1Ddsqg
	 z11bXt/EaXqvdHWQAHInz1W3va9Pz1ZvmptYM9ehxQaISdwJf7lcP3L1FDkqzid3z/D4G
	 CJj4+BQZ4DBczDI10zDB6SN+OrKQtcqq1j1tEyYjTTyRz/4B1XJntbNu52AY7Sy38AwYt
	 mcCvQu3GK/46lT7tm8zctxF8IoWuWUOA+lmVVzT3LfR+EIjO+d8fAe0cekC58v3ye/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y4GIOzDZ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56589606A32D
	for <linux-rt-users@vger.kernel.org>; Mon, 14 Dec 2026 18:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56589606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y4GIOzDZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797271758;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type;
	bh=Q+xaXgSjKFYh8dWXvXqsfKzPdVmiXME6spVoHn+Pk0Q=;
	b=Y4GIOzDZTNQdZszTq9HU/7IZ5Y/b8/vXNy6BOxhh2X9Ffc5xV1hspQjLFSds7RMRYRCHzJ
	FMsLXUv9Tgd89apfo/dXleY/ITwK2d98qa98Hm4WRxa+GAfN7zlTKuwhSllg6W3QcmmxW9
	xpbwqmxnRGsbFeRsH04jgNBm5pZqeiI=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-617-toouxiE0O3qKIGxS2S3EZw-1; Mon,
 14 Dec 2026 18:09:14 +0000
X-MC-Unique: toouxiE0O3qKIGxS2S3EZw-1
X-Mimecast-MFC-AGG-ID: toouxiE0O3qKIGxS2S3EZw_1797271752
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 76F1618004D2;
	Mon, 14 Dec 2026 18:09:11 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 36C7330002D6;
	Mon, 14 Dec 2026 18:09:09 +0000 (UTC)
Date: Mon, 14 Dec 2026 15:09:08 -0300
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
Subject: [ANNOUNCE] 5.10.276-rt172
Message-ID: <ayAwxONcaohrXucM@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

Hello RT-list!

I'm pleased to announce the 5.10.276-rt172 stable release.

This release is just an update to the new stable 5.10.276 version and
no RT-specific changes have been made.

You can get this release via the git tree at:

  git://git.kernel.org/pub/scm/linux/kernel/git/rt/linux-stable-rt.git

  branch: v5.10-rt
  Head SHA1: 64d7a2edab0e232661d9941db3f16aa3f49cae63

Or to build 5.10.276-rt172 directly, the following patches should be applied:

  https://www.kernel.org/pub/linux/kernel/v5.x/linux-5.10.tar.xz

  https://www.kernel.org/pub/linux/kernel/v5.x/patch-5.10.276.xz

  https://www.kernel.org/pub/linux/kernel/projects/rt/5.10/older/patch-5.10.276-rt172.patch.xz

This release has been tested under KernelCI as:

  https://dashboard.kernelci.org/tree/stable-rt/v5.10-rt-next/v5.10.276-rt172-rc1

Signing key fingerprint:

  9354 0649 9972 8D31 D464  D140 F394 A423 F8E6 7C26

All keys used for the above files and repositories can be found on the
following git repository:

   git://git.kernel.org/pub/scm/docs/kernel/pgpkeys.git

Enjoy!
Luis

